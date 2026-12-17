-- Raelhub UI v2.7 (Obsidian Mono Default + Auto-Density Snow + Mobile-Safe)
-- language: Luau | runtime: Roblox Client (PlayerGui) | target: Mobile (Touch) + PC (Mouse/Keyboard)

local AssetService = game:GetService("AssetService")
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local GUI_NAME = "RaelhubUI"
local DEFAULT_DISCORD_URL = "https://discord.gg/m6fvfhTZx"

local function resolveGuiParent(): Instance
	if typeof(gethui) == "function" then
		local ok, hui = pcall(gethui)
		if ok and typeof(hui) == "Instance" then
			return hui
		end
	end
	local okCore, coreGui = pcall(game.GetService, game, "CoreGui")
	if okCore and coreGui then
		local okTest = pcall(function()
			local _ = coreGui.Name
		end)
		if okTest then
			return coreGui
		end
	end
	return PlayerGui
end

local GuiHost = resolveGuiParent()

if typeof(shared) == "table" and typeof(shared._RaelhubCleanup) == "function" then
	pcall(shared._RaelhubCleanup)
	shared._RaelhubCleanup = nil
end

for _, container in ipairs({ GuiHost, PlayerGui }) do
	local old = container:FindFirstChild(GUI_NAME)
	if old then
		pcall(function()
			old:Destroy()
		end)
	end
end

local function copyToClipboard(text: string): boolean
	local fn = (typeof(setclipboard) == "function" and setclipboard)
		or (typeof(toclipboard) == "function" and toclipboard)
		or (typeof(Clipboard) == "table" and typeof(Clipboard.set) == "function" and Clipboard.set)
		or nil
	if fn then
		local ok = pcall(fn, text)
		return ok
	end
	return false
end

-- Embedded 72x72 RGBA RLE transparent cutout of Raelhub Winged-R Emblem (renders via native AssetService EditableImage)
local LOGO_SIZE = 72
local LOGO_RLE72_B64 =
	"f39/fwmB/6r/A7+U/wxGhf+q/wOMXMV0fEu8on5UvmeEVtEymWbMBUOIgVHKNXxKwd99Tb2ogVq+p4FVv6F7VcR6g2DFQoNkuSGZZv8FNJZ/X78If0zBMoRHwTJ/Rb0+g0e/QIVMvj+FSL4/g0rBPoNHv0CDSb1Cg06/RIVXwD2ATsG1iFDJlH9btg6BWck5d1W9cXxZv5yAX76zfGLCmXlfv2V4XcA5////AQGeenC8MnBqvk9qZ71KaGi7TGhru0xjbbxNZW+9TmBwvE1gc8BNXnW9Tlt4vU5YfL1OV327T1Z/vFBUgbxRUH+6Uk2CulJNiLpSTYu6UkqPvVJJkLtTRZC6VUWXvFRFl7xURZa6VUKZulU/nLpVP6O5VEKovVU9qLtbQbPDLxGQf1+/CIZLw5+BQb/RgUPDhIdIw4mHSsONhUnCi4lKxIaHTMOJiUvDjYdRwpOJVsGRgk7CnI1Tz4fMmf8K////Aq5r8RMBpXZevSt6Z7lReF/DfXZgwK97ZcO1g2/FPn94zExxa8GmbWnAn2pqwKBpbMCiZWy/pGVtwKZlcMCjZHLBpWFywKdcecCmWnvAp1d9v6lYfr6qVoHAq1OBvqtRhr+tUYu/rFCOvaxNkb+sSpS+rkiSvrFFmb2wRZu9sEaavrFCm76xP56+sT6kvq8/pr+1PKm+vjusvNs/qbpdEbeLSM4qhUjArIpEx2WLRecLkUjaDpZR3BaKSskYf1G5Fn9KvxiKSr8YhEe3GXI/shRjRqkSf3+/BL+/vwSIWsGVhlXFxI5W3VuISL8cVUSZD2JYsBp3ZMZtem3KYltItg5YWKYaXlSpG15UqRtbW60cT1enHVdXpx1bW6McV1enHVdXpx1VXaEeTF2qHkpipB9MZqEeTGahHkxmoR5MZqEeTG6hHkxuoR5Md6EeRHehHkpznB9Ke5wfQXucH0p7pB8/d58gPHCdIj+buCRRrcsZAH9/AjmmtUJCr7znRLG8bBGCgkfEJ4dIwaqJRMVZAY+lbtwljEvIpZRK1KeNQ86pkUHRp5A+0qaQP9GkkEPTq5BP0pqDV8Edc1KkH5BZ1MKbXO7/g1LO+Ydg18aCYddzAaJxXsNRfGTYunxm3Kp7atusd23drXNt3a5wcN2vbXbdrmx53a5rfNywZ4Der2SD37Fiht6yXoreslqP37JakuKyV5TislSb4rFOoOOyTqDjs06m47JJq+OySqzis0iu4rRDs+S0P7jktDu54bc/x+G9TrfPt7LY5RRMrsA5W6O3GUGsuT4+sb3sO628axG3hUjIKodLv62LSMJUtm22B5NHxY6fTOD/nEXj/5VA2/+VQd3/l0Pe/5hG4v+dUOn/jU7PwotRxRZjRqkSi1fQupph7f+UYvH/jmPq/3tZynprWLAagmvaypJ5//+Fc/H/f3jy/3548f96e/L/doLz/3WF9P9yivb/b472/2qU+P9nmvj/Yp34/1+i/P9dpv3/WKz9/1Sx/f9Ot///TLv//0rA//9HxP//Rsf//0PL//8/0f//OtT//zXh//9B4///Ub/ccEanvTo93u/xQNXnxmObxhIyqLcyPq2660Ovu2oRgohNwyuESr+1g0bCYQGzjETCf5FA0v+PPdL/iz7N/49B0v+NQtL/jkTW/5hK5P+LTdG5d2bMD21bfw6NXNO7kV/s/4ha6P+EXt79dla5WF1dhhN9atPfinb3/3xy6/97dOz/d3nt/3SA7v9ygvD/bYfy/2yL8/9okfT/Y5f1/2GZ9v9dn/f/W6T3/1Sp9/9Qrvf/TLL5/0q3/P9FvP3/Rb7+/0LC//8/yP//PM3//znV//882f//RbffgVo8WhE5xdzSL/D//zDu//9A1+m6qY2pCT6msDFDsr7qRLG6cAyBf3/UBrKZ/woDgoFIwDWGTL69iFDHUgGzi0TAfpZE1v+TQtf/jkLQ/45C0v+MQ9L/jETX/5hQ5f+PVNO9eWHCFV9KnxiEWdW+i17q/4lh6f+EZNrwcF26NHNkqjODceLPe23j5Hhx3951duHhdHri4nB+4+Jtg+bha4Xm4WmL5+Fkj+biYZLo4l+V5+Rdm+jmWaHo5VSj6eVSperlUKrs5U2v6+ZJsOroR7bq6EW86+ZDv+roRszr50zC6ZlmZpkUQMXjmzTl//8p2vz/Jtz6/y/v//9A2ey/WLG8FzyruTdAr7vmQK+5ZwuDkW3aB4tgy1+DScByi0XYIQKCjFLFKIlSvquJV8VMAbOPScKHmknZ/5RD1/+MQdD/jUPT/41F1P+MSNj/mVPp/4xR1L6FVMIVYVSpFYRd0r+QZuj/i2vs/4Bo2dxqVL8kal+0GGFYsDdiWLAxWFimMVtbqDJbW6gyW2CjMlZgozJYaKYxUWWoMlBppTNMZaM1SmqiN1BxpTZLbKU2S2ylNkZxoDZKc6I3RHajOER/ozhFgaI3RISjOE2Eozh/AAAGS67AVTzj/P8r3v//KNf4/yfY9f8k3Pj/Lff//z7d79BetssjPa23Mjyxu+M6s71KC4iITcMrhUfHx4ZDyeqBQcWbi0vHQF8/nwiRV8sjhVG/rIhRyFQBr45JwoqYR9v/kkHZ/45D0v+NRtT/ikjV/4xJ2v+WUej/h1XTtnNcuQtyTIwUhmDTw4xs7v+Jbe7/emXWv1Uq1AaCgsYtdXPPzHV02sxtc9DLaHTQy2N40ctjfNPLYIHTy1+F1ctciNjLWo7aylmR2cpUk9nKU5rayk+c3MpLotzKSafeykar38pBruHKQbDgyj2148pCwe3KSbLWnWGdtCI6utC7Nuf//ybb+v8i2ff/Jen//y3v/v851ebRY67AKQGBOLC/rTmzvY0MiIVIxy6CQ8XbkEXa/4E+wfqGQ8jAhEbIZnpGvV6DT76+iE/FRwGxiUfEi5dJ3f+SRdr/jEXT/41J1v+NSdf/ik3a/5JY6P+EWNO7cWPGEltImhyAZNXDimzu/4Vs7v9yY8ipRS5zC3Nz052Ii///d4L2/3CC7/9vh/L/boz1/2mS9v9mmPf/Ypv5/1+f+v9cpfr/Waj5/1eu+/9Rsv3/Tbn+/0q+//9Gwf//Q8X//0HI//88zv//OtL//0Hc//9OweWih1ppETW4y7ky8P//L/D//zXZ7OU9v891S5elJVDH0FJtztoVPLC9oDyxvIMNiHpHvDKEQsfYikDT/4hB0P+MRtL/iETK14FAweOIRsrofUTCQwGwi0rClJhM3v+QR9v/i0jV/41K1/+ITtj/h1Ld/5Je7P+EW9S6f1+/EG5Yphd9ZNPBhm7w/4Zy6/92ZcSIACoABm5wzrF5gPX/annm/2h/5P9mhen/Y4jq/2GO6f9bk+n/WJXp/1Wb6/9Sn+z/UKPs/0yo7v9HrfD/RbLx/0S28f9AufP/PL3y/znD8/83xPL/NM76/zze//9HwuGcUXqOGT/L2qlD1OejS42dLz+htTQ55vfHOt3o4kOWrCI8sL2cO627gQ6If0S/PIdFyuGMRNP/hUDJ/4pD0f+JP8//kULa/4pGyvCIT8lHAa+KTMSQlUzf/49J3P+LStP/iU7X/4VS2f+IVd3/kGDt/4Rf17VxOKkJXVCTE3tp1MKPfPr/i3zz/3pu1WgzGWYKam/RznmH/P9xiff/b4/3/2qS9v9nl/b/Ypz2/2Cf9v9dpfj/Wqv6/1av+v9Ssvz/TLj+/0u9//9EufX/P7ny/z298v85wvT/OMX0/zXJ9P8v0Pn/OOP//0jI5JtbSFsOVWp/GEDC2H4v4fPwJf///y7k9s1LjaAbOrC9nDmvvYAPiH9IvUaISMvdjUTW/4s/1f+JQND/i0HO/5hK4P+FR8LSsn//CgGui0rFj5hQ4f+OS9r/iUzW/4hQ2f+GVNn/hFff/4xj7v+AXtG1cVS4EmRUqSF9b9Olhnbx3HVq1f1rZblYZ2fOKnZ/48R0iOzbbojo1WmM6NRlkOnUYpLo1WKV6NdgnOrVXKDq1lij7NdUp+3XVKzs01Ct69tHufP/Qr/4/z+88P86wvP/N8Xz/zTJ9P8wy/X/MOD//zvR7d9Sc5QfPsngnjDv//8h6///IfH//y/f881IkaMcOq++nTmtvYEQiHlItiqDRsN0h0LJyotGzP+XStr/lkjb/4FAws6IUctniFHBdAGJi03CkJVR4f+MT97/iFHa/4VU2f+BVtn/glrf/4to7f9+ZtO2i3PnCwGCVE2iIWVcuVh5dMtaAZ5jY7gSXWmuKVRkqSFMZqEeV2evIFJhrCJXZa4jWmmsIlJprCJNaqkkTXGpJFJzpB9DaZYiUKXUi0zD+f9Axfv/OsHx/zfF8/80yvT/Mcz1/zHd//84zfDUTXiiJDHW7NQk7P//Id75/yHy//8w4PLOSJGjHDuuvJ47rb2BEpZVVX8GiU/NQ4dHwqiSR9f9gkHFyH9DvYCXUNn/jU/QcwB/AAKKTsWTlVfj/4tT3f+EVNn/glfc/4Fa2f+FZOb/hGrg9Hxl0S13btQedWzRWXxwySt7e8EdZpn/BQKKcHzJVmV30HNhfL19XHu/hFh9wIJVf8GAVYPBgFOGwINQhr+FVI3Ci12ayUwBkFCq2YJJxPj+PMj6/zbD8v80yfT/MMv0/zHc//86ze/UTX+bJC/P6M0m6f//Id/7/yHy//8w4PLOSJGjHD2vvp09rb2BEIOff98IiVTLZIFGvlN/Vb8MAYWFScSLgkS93oFAwH6WSt3/lEzc/YhQy3IBmoRRx5yMVNv/hVPc/4JW2/+CW9v/hGPk/4Fn3+p4Y9skZl6/YWxjx9l0b8CncnK9t3J0wpdrbrtmbnK/PGZ1y5pkd83xXHK3jGF+voNbfryDV4K8g1mGvINVh7yGUoi7hVeRwY5am8vQVJPAcgGPTrDYf0LH9fc3yff/M8n0/y/L9P8y3P//PNDx0kiKmCMwz+jNJur//yHe+v8h8f//MOHzzUiRoxw+sL2cPa29gRGcf0u7YolGyfaSR9jHgUS6kntHx0CFVMZjgUO/gI5E0/+WSOH/llHe+YtV1F9nR68gf0/K9opV4v+CVtr/glrb/4Vi5P+BZ9/pf2nhImhhvGtqYr+UkZH+B3JywTpzc7tfa2/CjGpwvq9kcbvFa4HV9W2G3XIHkliazytZnszOVJnFXVUAAANGvei/PtP//zPJ9P8wy/X/Md3//zrS8dJQg5gjL9DozSbp//8h3vn/IvH//zLi88xUl6kbOrG+nTuvu4ESk4pFx4GXSOD/nErm/4tLz8WRtv4HhUq5XJNI2P+PRtb/mlDp/41Q1bRnS50vf1HI8opX4f+DV9r/g1rb/4Vi5P+BZt7peGHZImlnvmpsZ7+ZBIRncbwbbnS2LnKG5Fdtf8mKg5XBHQeRUJzJZUyUv7SZZpkFS8Htrz7T//8yyfT/MMv1/zHc//840/HRS4edIjDP5s4l6v//Id/4/yLx//8y3fLOUYijHDqxvp09rb2BEpOLXOcLhkfEvZdI3f+VR9z/ikrNe39GtV6SStf/j0bX/5VO5f+KUNOxa0mmNIBQyPWKWOD/g1fa/4Na2v+FYuT/gWbe6XRl2iNpZrxoa2bAmAiAf39/AgeRUJTET0qQu6t/ZrIKSb/rtT3T//8yyfT/MMv1/zHd//840fHRS4edIjDP584k6///IOD3/yPy//8y3vLOT4OnHTqvvp08rL6CE5KFS8UsjkfN3phF5v9/P8HQf0S+epJJ0v+ORtf/lE7k/4xS1a5uRqAzgU/I9IxY4f+EWNv/glna/4Rh4/+AZt7pdGXaI2pnvmdsY76XEJFKlMJZTJS8tI1UqQlKvu2zPNP//zLJ9P8wzPX/MN3//zfP8NNGf5skMM/ozSTq//8g3/j/IvH//zLe8s5Pg54dOrC9nDutu4EUkX9EvVKUR9r9gz/D1ntAvH6SSdL/jUbX/5RO5P+MUtWubkugM4BQyPSKWOH/g1fa/4JZ2f+EYOL/gGXd6Xhp2SJpZrxoa2S+kw+CUK7xE1Sdy75Sm8J2AY5Juui5PNP//zLK9f8wzPX/L93//zjP8NNQg6AjMM/ozSbq//8i3vn/I/D//zLe8s5Pg54dOrC9nDutu4EVoYtIyJqCQ77ge0DAfpFJ0/+ORdf/lE7k/4xR1a1rTKMyf1DJ9IpW4f+CV9n/g1nb/4Rh5f9+Y97pe2LeH2hmunBrZb6rh3jwEXFx8BJ4eOQTcmbYFGt45BNmctgUZn/lFGZ/5RRmjOUUZn/lFGaM5RRmjOUUVIXaFV+P3xBUl9QqW6HUtlabypwBj06dx2FDwvDxOMv7/zPJ9f8wzPX/MN3//zbP8NJIg5gjMM/ozSbq//8h3vj/I/D//zLf881RkaMcOrG+nTmtu4EVoH9MvxSDT8R2f0W/gJBH0/+ORdf/lE7k/4tQ1K5wR6Mygk7J84tW4f+CV9r/g1vc/4Rh5/+CYt/oeGHZIm9pv1BtaLvkbmy9uGtrv7BobcCvZW6+smNxvrNidr6zX3e/tlx5vrlbfb63Wn6+uVmAvbtYgr28V4S+vlWGvr5TjMLTUpHGkQGQVJjHYUzC9PQ7zP3/NsTy/zTJ9P8wy/X/L9///zjQ8tpLeJYiMs/nyyjp//8h3vr/I/D//zLf881RkaMcO6y8njurvYEUoIVY0heLVMdYoovnC4VGvWmSSdf/jkbX/5VN4/+KUNOvbkagM4JQyPOKWOH/g1fa/4Nc2v+HYef/hmTi73xl1y1/f38CdHS0GG5usyVlbbYjXm22I15ttiNeba4jZXS2I1xxsSRccbEkXHGxJFx4sSRZdawlWXyzJV1/riZXfLQpV3+nIAGRUpfIY0267vpDy///OMLy/zjF8v8zyfT/Lc34/znm//9HzfCvaTxaETDM5dYn6P//Id76/yTw//8y3/HRR4efIDytvp09q72BFLONQs8bgUm/rZBYvBeHRrhalErY/45G1v+VTeP/iU/TsG5LoDOAUMjziVjh/4JX2f+DW93/kGjy/4Nk2cqPf+8QPz+fCHdrxFN3bddib2zUZW922WVtd9ZkZ3vVY2V62GRjfNtkZojcYWKJ3WJhjd1jYZDdY1uW3WJXl91jVKDiZFqp411TotuHSbXr9EPF/P89vvH/OcPy/zjE8v8yyfX/Nt3//0LI78RbiaMnQL7ZgjDe9P0l4fv/Id33/yT0//814fTVW4SjGTuvvJo6q7yGFLCKSt8YgUnApIRRwRmKSLlclEnY/45F1/+VTeP/iU7UsGlLpTN+Ucj1iVjg/4NX2/+MYuz/hWXazG9bxCdIbW0HfGnXmoFy6v+Bde//fHnt/3iB7/92g/D/cYnw/2yN8/9qkfT/aJb3/2Sb9/9joPf/YaX5/1qp+P9WrPj/VbL6/1G5/f9Nv///Q7z4/0C68P89vvH/OsPy/zfG9P892v//RcXsw1pznB9DwtZxN+X6+yrj/v8m2vf/Iuf//yzm9/5A0ORzAYE9sLzDPbG9hBSNikrfGIBJwKOEUcEZh0a4XpRJ2f+ORdb/lU3k/4tQ1a5uS6AzflHI9YtZ4v+PYO3/gmDazGpcuCQBoIFt1ZqIc+//fG3o/3hw5v90dOb/cHrm/3B96P9sgur/Z4bs/2OK6/9hkOz/XZTt/1ua7f9YoO//UKPu/06m8P9Mq+//RrHy/0O08/9Dt/L/QLvy/z2+8P84xPT/Qtf//0vG7shXcpomR7nZbjjb+/sq4f//KNf5/yjk//8z5fz/PcvefAGCPLDAhkTAzNNNzdskFK6KStQYg0vCn4pVyRiGRblflUra/45G1v+VTeT/i1DUrmtHnjKAUMrzmGP0/4hg2NNuVr8sPwA/BH9p1JaHbuz/f2rl/3hr3/93cOP/dXTi/3B54/9tfeX/aoHn/2aF6P9iien/YI/q/1yT6v9amOn/V53r/1Kh7P9OpO3/TKnu/0iw8P9FtPD/Q7fy/0C68v88vvP/P9L//0rA7MtRc5wsSbfYcjzX+P0u3P//KdP3/yjh//835vr/Q8PahAGCO7HBeT6/z9VCzeMuFa2UStQYhErAoIRRwRmHR7lglUrZ/45G1/+WTuT/i1HUr25LoDOFVM37jl7hz3ZXuiltSJEHgWPQmohq6v+AZuP/e2fc/3hs4v94buP/dHTk/2965P9sfOX/aILn/2aF6f9jiur/X4/p/1yT6v9Yl+n/WZ/v/1mq+f9Wrvv/UbP9/0y5//9Jvv//RsL//0TG//9J0f//Sr7sxlRxlCRJtd1rP9b4/DPZ/v8sz/f/Kt3//zXe+f9DwNmHAYJCscV3Q8LU10bS6ygWipBN3ReCSsCgjlHBGYdFvGCVStn/jkbX/5ZO5P+LT9OwdVOvPX1Tv9BzTsgqAaCHZdORkG3v/4Jj4f9+ZNz/e2ff/3hs4P94buL/dHTk/2965P9tfOT/aIHm/2aF6P9jiuf/YJDp/1yT6/9cmvD/VIvV9U2GxNZRks7YS5TOzUeY0MlFnNDKRJ/Nykeq28pQsd2uX4WyKEyu12g+z/n6NNX//zDL9v8w2v7/ON7+/0S+2oYBgkSzx3NJw9nXStnvMBeKllHcFoJKwZ5/TroahkS9YZRL2v+ORtb/lk7k/4pP1bF0Taw7gVPA2IFUzj8BkYVk0G2JaOP5hmfn/31l3P97Z9//eGzf/3hv4P91dOL/b3rk/2185P9ogeb/Z4Xo/2OJ6P9gj+j/XZLp/2Ce8v9clN7lVHGpLQGMZYy4OkV2pElHd59ASnmgQUd7o0A/d5tAS6jNgUXJ9vw30f//Msjz/zLU/f8+3fz/RrbYkAGCPa7EaEfA1dNR0+Y1GIuQTd0XhUzBnYpVvxiKSbtelErZ/45G1/+WTuT/i1DUr2tHnjKGUc38jF3e43VXwkMBkH9jzWyGaeH5g2no/3to3f94bN//eHDg/3V04f9veeP/bXzk/2iB5v9ohej/Y4np/16O6v9ckun/WZjn/2Kp+v9hmOC1AY9blMKhVLDm/Uuu6e9LsOjwRrTp70K05fJCxvX/PdD//zfK+P820v7/Pdf8/0W315P/AAABSbXJZEm91dNDxeI1GYyQTd0XhUzBnYpVvxiHRrhek0va/45G1/+WTeP/jFLUrnBMozKBTsnzk17v/4Zf1eV9XsRBAZt+Zs1thG7j+4Ft6P93at3/d3Df/3Rz4v9ueOX/bXvm/2iA5v9lheb/Y4nn/1+P6f9ck+r/Wpjp/1ig7v9fq/n/WIvFhVeDrx1Us+7cT8r//0TA+/9Cxf3/QMb9/zvC9v9Ayvf/QdX+/0PT+P9Ht9mOAYJKtMtjUsHY01DD4TwajZBY3ReDTMGdilW/GIhIuV+TS9r/jkbX/5ZN5P+LT9SwbkalM4FQx/SKWOD/jF7n/4Zg2993Wcc8AZl5as9xhHDn+4Z49v+BefD/gH7y/3qE9P93iPX/cYz3/2+S+f9pkvP/YZDp/12U6f9bmen/V5vp/1eo+P9bqPH2Wo7GRFCRyEZOt+74Q774/0C57/8+w/f/QLLg/0SWv5VBnbuTR52+dgGCRq/LWk291s9Qvt4/G46WUdwWhUzAn45RwRmKSbhelErZ/45F1v+VTeP/ik7Ur25LoDOCUMjziVfg/4FU2P+IXef/hGHZ5X1fyUMBln1u1GaBdOSienLco3h13KVzed2mbnzdpmx+4KVpgd+kZ4be1miY8/9dler/Wpnp/1ic6v9Un+v/V7D+/1ij49xxY3ESTZjJfU7F//9Cvvf/PcH0/0PH9f9InsmKAoJMrcdhTbjTy0zA2zkcj5ZR3BaDTMCfjlHBGYpJuF6UStn/jkXX/5VN4/+MUNSucEyjMoFRyPKIVuD/glTZ/4BY2f+MZuz/gWXX2n906RgBlkREmQ9cUaIWVFSpFVFRohZRUaIWXFyiFhwcVAlcZ60vZ5Hk22af+P9amen/V5zr/1Sg7P9Qpe3/V7f//1Sc06tcFwALU7LmtEvL//8+v/L/O8v6/0PH8v9MpcphAYFHqMDDQqi/sR2rekfWGYFLwJ+QWMcXiUq6XZVJ2f+ORdf/lk3j/4xS1K5rR6MygU/H8YlW4P+EVNr/g1ra/4Rf5P+BYt7ueGTWJndxyC9xbcaobmnApGtqwJxmbcCgY27BoWl1wKpte8iRSEi2B1x6vE1ilub9XZ7y/1eb6P9Touv/UKXs/02s8/9Xt/n/WpvVbld7riNLuOfmQcr//znA8P880v//Scz04l2n0ylLx9UlSrPLx0602UQcmI5H1hmDS8CfilW/GIdGu16TSNj/jUbV/5ZO4v+LT9Owa0ejMoBOx/CKVt//hVXa/4Ja2P+EYOL/gGHe6Hdd3R5tZr1tc2rExG9svVJsbLxQZ268UWRxvFFpcrtXaXrJq2d7y48Bkl+H0YZko/b/WJ3u/1Oh6v9Qpez/TKjr/0+3/P9WtPTvWISrNEiVtkZGve//Pcn7/zjE8v8+2v//QbbYyVUAAANLudFUSq/L1UijvxwbkY5H1hmCSsCgilXJGIRFuWCTSNj/jUXV/5ZN5P+LT9WzcEejMoBOx/CKVd7/hlTZ/4Ja2v+EYeP/gGLc6INi3h9sZb5qb2O/kAWCY27HF2N2v85db7ZiAY5ilNu6YKv+/1Gg6/9Qpez/Tans/0ut7/9QwP//T6ne00seSxFPq9qKSNX//zbJ9v8yyvT/Otf//0ex144BgkOlwKJGrsS0VVVVAxqRlErUGIJKv6CKVckYh0W8YJNJ2P+NQ9T/mU/q/41U169qSp8wf03H8opV3v+FVNn/glra/4Rh4/+BZdzod2ffIGpjumlwZL+YBpVhdbo/ZXvD2GFwyiJRbqIsXpnk6lis+v9QpOv/TKnt/0ut7/9HsvP/TsP//1Ks35tjRn8SSLbexj7Z//8y0Pv/Mdr//z/Y+fxLuN5eM///BUu81r1OwNpvGpGWUdwWg0vAn4lOuhqIRr9hlEnY/5ZH3/+PTNrsiFLQR3NKpB+ATsf5ilbf/4RV2f+CWtr/hGHj/4Jl3Oh/X98gamO6aW9lvpcHgWuCzXdjfsa5AZJekM9cXKny+lOq9P9Mqez/Sq3u/0ax8P9Euvj/TsH5/0mXxGU6e5gjQbfa3jvB6fo6vuL6Os/q/Ue+29xqlKoYQrDIKkayyeBEp7ZDGYaWUdwWhUvBnolOxBqHS71inlDm/5RM2PF+SMRbAYlyRp4dgE7H+YpW4P+EVNj/gVnZ/4Ng4v+BZd7of2ffIGhjvWltY7+ZB4IzM5kFYH2+s156vYwBjliUz5tbs/z/S6nv/0qt7v9IsvD/RLXx/0TF//9JuObxTousPkdvfCdHk7IyR4moMkORsDFLpbkzY3mQFwGCQKy8b0Wzx9hEpsQaGIWWUdwWhUvBnoRRtxmKTMNrlU/Y/Y1Lzl4CiXVJtTSDTs78iFXf/4RU2P+BWdn/hGDj/4Fl3uh/Z98gaWK7am1jwJoIkmmDwR1ihsbPY4zWRThUOAlYmtjSVrX//0ut7/9HsvD/Rbbx/z+78v9Bx/v/Q7fl4kW84aVAweSlP8LmpD7H56A6y+WiPtTjsEvF128BgUrG3JpLx96bGISKStQYhErAoIdPxyCUX9BIgUy7agKKcEvDIohQ0b+NUOD/hFHZ/4VV2f+BWdn/gmDi/4Fl3uiHZ98gZGG8a2piv5kJlWaP0FJhhMXRWXKyFGGS0y9brvLpUrj9/0ay8P9EtvD/P7vx/zy98f88y/7/Ptb//zrZ//813f//MeH//zDk//8u7v//ON3x/0KptlQ8lqURQ7fK0kGwv3EXg4pK1BiDSr+hgkq6KX+//wQCi3NNwSGMUNTBllTm/4dO2P+EUdf/hFXZ/4BZ2f+CYOL/gGXe6H9f3yBnYrtqbGW+lwqBXH68lVyDv60BklKQxHZVufr/R7f3/0S28P8/u/L/Pb3y/znC8/81xPP/Msj0/y/L9f8rz/b/KNL2/ybU+P8p6f//OdXp4l2Zqh48qrkzRrfG4UW+yzsWgopK3xiBScCjfEq6KQKMelTGG4xP0sGZUeX/jEza/4dP1/+FU9j/glXZ/4FZ2f+DYOL/gmLc6Iti3h9mYbxrbWK/mAqCXIvnC2OMy7tnktJsAY5Sn9WrTr///0K28v8/uvH/Pr3w/zrC8f83xfP/M8rz/zDM9f8s0Pb/KtP2/yjW9/8j2Pn/K+3//z7J3rQBgkvO3GlLy9jAc/7+CxWChEfWGYFIwKJ8SropAY2DSr0fi03QvphO5v+OSNj/i0zY/4hP2f+FU9j/glXZ/4FZ2f+DYOL/gmTc6Itq3h9pXbtqcGG/mAuSW4vONVuMxdxTg7g6dbDXDVKu5NNIw///P7nw/z+98P85wvH/N8Xz/zPK8/8xzPX/Ls/2/yrT9v8o1vf/Jtj1/yPf+P8u6/3/O7nIhAGBQ7TGuEKzwaYVkY5H1hmEScCge025IYtRxRaPS8+8l0zj/4xG2f+MSdb/ikvX/4hQ1/+FU9j/g1ba/4JZ2P+DYOP/gWTb6Iti3h9oYb1pbGK/mQyVU4G3bleKwcs/P78ET4m6Sk617PtDw/z/Pr3v/znD8v84xPL/Ncjz/zLM9f8uz/b/KtP2/yjW9v8l2fX/JNnz/yHp/v8y4fH4TLbLRip/lAxAu8rVQrzPYBSRjkfWGYNIv6GKVb8Yh0q8YJpO4/+ORtn/ikfU/4tJ1v+KStb/iE/X/4RT2P+DVtn/g1nY/4Ng4/+AZNvoi2LeH2VjvWlrY76aDYFdkc+cXpPNlQGSU6PWg0vF/P8+wfP/OsLx/zfE8f81x/P/M8v1/y3P9v8q0/f/KNb4/ybZ9v8j3PT/IN/1/yfy//883u7UPIeWEUbF4DpFxdXSRsbbJBORhEfWGYBKv6GKX78Yh0a7XpJH2f+ORtf/ikfT/4hI0/+KSdb/iE/Y/4JU1v+DVtf/gVnZ/4Jg4f99ZdnoiG7dHmdgu2ptYb6aDZJVf8kYW5DC0lmPvV5VKqoGTbDduEbM//86wfL/OMPy/zTI8v8xyvP/Lc32/yrS+P8p1fj/Jtf0/yHd8/8h3vX/IeD6/yr0//84xdKtAYI/sL+JP7LA0TibqRISkX9E1xqBSsGhil+/GIpHvGCZS+D/lUni/5JK3v+QTN3/kU3h/45T4P+KWOD/ilvi/4he4/+LZe3/gWbd8Hts4CFsYLxnbWHAlw6VW5TCQ1iUxdlekdMjPYOSIUaw3u9D1f//Os7+/zjS//821v//MNn//y3e//8r4f//KOT//yPo/v8i7P//Iez//x7y//8s+P//P9nkdUi2tgdExdK2Q8TTjBKRikrfGINNwpt/Sr8YkVLGTZZO2OKQSdbdkErU3Y9M1d6PUNbdjFTW3YhW2d+HWdnghl3a4Ilj3+OFatrNhXndF25hvmZuYsCWD4FZnc54V5jJtAGSV6veT1DE7eNCwuntP8Tr6D/I6+g5y+voNs7r6TPR6uoy0urqLtXq6y3Z6usq2urrKNvr6inn6vA71+HnacfTKT3K2x1Fx9LNR8TRThGOlErfGIJLwJx3R7cgmWbMBXlFsyx8R7cnfEe3J3lGuCh8TrcnfE63J29KuilzSLYqc062KnFPry1yXbsmAYFpX79obGC+lw+CVI2pCU6Ru7xQkruLAY5TgqsrQo2pNj6RqzE+kaYxPY6oMj2TrTI8kaozPJaqMzqTqzQ6mKs0NZirNDKgqjMunas3NKWyP2vJ1hMBgjyyv1BAs7/ZQbfDKxCRk1DWE4NKwLiCSMCTg0rGY4NLxl+ET8dgglbGXoNYxl9+XMVhf2DFYoBexWF8X8dgemDFYnZhxmN4YcNmeWPHaW9ivcRwY7+cEJZPn88gVJ3K0U6Uv6BOmMNrSpfCcUyZxHFJnMJySZzCckafwXBFosJxR6XCckWlwnJCqMNzQK7CckCuwnI/ssJxO7PDcDq0wns/scGBOa67eDbBz+4+yNe8RXOLCw+Rv3//BIlPwl2BTLuMg029gIJNvYGCUb2BglS9gX5XvIN9Wr2EfF27hX5cu4V8XbuFeV++hnZhu4h2YbyKeGK9jHRkupV5asVDEZVSmMk+TJG5pkuUupxMmLuaTJi7mkqbu5pInbuaR567mkWhu5tForqdQ6O7nkGlup8+p7qgPqu7nzutu585rbqfOq26oD2suqM6rbqgMa67nDmxvY1atMMRf39/fQ=="

local function decodeBase64Exact(data: string): buffer
	local clean = string.gsub(data, "[^A-Za-z0-9+/=]", "")
	local pad = 0
	if string.sub(clean, -2) == "==" then
		pad = 2
	elseif string.sub(clean, -1) == "=" then
		pad = 1
	end

	local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local map: { [number]: number } = {}
	for i = 1, #alphabet do
		map[string.byte(alphabet, i)] = i - 1
	end
	map[string.byte("=")] = 0

	local outLen = math.floor(#clean / 4) * 3 - pad
	local buf = buffer.create(math.max(outLen, 0))
	local pos = 0

	for i = 1, #clean, 4 do
		local a = map[string.byte(clean, i)] or 0
		local b = map[string.byte(clean, i + 1)] or 0
		local c = map[string.byte(clean, i + 2)] or 0
		local d = map[string.byte(clean, i + 3)] or 0
		local triple = a * 262144 + b * 4096 + c * 64 + d

		local b1 = math.floor(triple / 65536) % 256
		local b2 = math.floor(triple / 256) % 256
		local b3 = triple % 256

		if pos < outLen then
			buffer.writeu8(buf, pos, b1)
			pos += 1
		end
		if pos < outLen then
			buffer.writeu8(buf, pos, b2)
			pos += 1
		end
		if pos < outLen then
			buffer.writeu8(buf, pos, b3)
			pos += 1
		end
	end

	return buf
end

local function createEmbeddedLogoContent(): (Content?, EditableImage?)
	local ok, contentObj, eiObj = pcall(function()
		local rleBuf = decodeBase64Exact(LOGO_RLE72_B64)
		local rleLen = buffer.len(rleBuf)
		local totalBytes = LOGO_SIZE * LOGO_SIZE * 4
		local pixels = buffer.create(totalBytes)

		local src = 0
		local dst = 0
		while src < rleLen and dst < totalBytes do
			local ctrl = buffer.readu8(rleBuf, src)
			src += 1
			if ctrl < 128 then
				dst += ctrl * 4
			else
				local count = ctrl - 127
				local byteCount = count * 4
				if src + byteCount <= rleLen and dst + byteCount <= totalBytes then
					buffer.copy(pixels, dst, rleBuf, src, byteCount)
				end
				src += byteCount
				dst += byteCount
			end
		end

		local ei = AssetService:CreateEditableImage({ Size = Vector2.new(LOGO_SIZE, LOGO_SIZE) })
		ei:WritePixelsBuffer(Vector2.zero, Vector2.new(LOGO_SIZE, LOGO_SIZE), pixels)
		return Content.fromObject(ei), ei
	end)

	if ok and contentObj then
		return contentObj, eiObj
	end
	return nil, nil
end

local function getPlayerHeadshot(userId: number): string
	return string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", math.max(userId, 1))
end

local function colorToHex(c: Color3): string
	return string.format("#%02X%02X%02X", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
end

local function formatBrandRichText(title: string, pal: any): string
	local upper = string.upper(title)
	local mid = math.max(1, math.floor(#upper / 2))
	if upper == "RAELHUB" then
		mid = 4
	end
	local left = string.sub(upper, 1, mid)
	local right = string.sub(upper, mid + 1)
	return string.format(
		'<font color="%s">%s</font><font color="%s">%s</font>',
		colorToHex(pal.Accent),
		left,
		colorToHex(pal.AccentSecondary),
		right
	)
end

local Palettes = {
	["Raelhub Neon"] = {
		Accent = Color3.fromRGB(56, 206, 255),
		AccentSecondary = Color3.fromRGB(168, 96, 255),
		AccentSoft = Color3.fromRGB(20, 30, 42),
		Glow = Color3.fromRGB(96, 226, 255),
	},
	["Obsidian Mono"] = {
		Accent = Color3.fromRGB(238, 238, 244),
		AccentSecondary = Color3.fromRGB(156, 156, 168),
		AccentSoft = Color3.fromRGB(30, 30, 36),
		Glow = Color3.fromRGB(220, 220, 230),
	},
	["Cyber Indigo"] = {
		Accent = Color3.fromRGB(108, 134, 255),
		AccentSecondary = Color3.fromRGB(174, 96, 250),
		AccentSoft = Color3.fromRGB(24, 26, 44),
		Glow = Color3.fromRGB(138, 160, 255),
	},
	["Emerald Pulse"] = {
		Accent = Color3.fromRGB(32, 214, 148),
		AccentSecondary = Color3.fromRGB(20, 184, 212),
		AccentSoft = Color3.fromRGB(16, 36, 32),
		Glow = Color3.fromRGB(64, 232, 174),
	},
	["Crimson Gold"] = {
		Accent = Color3.fromRGB(245, 96, 110),
		AccentSecondary = Color3.fromRGB(251, 180, 72),
		AccentSoft = Color3.fromRGB(44, 20, 26),
		Glow = Color3.fromRGB(255, 142, 108),
	},
	["Sakura Neon"] = {
		Accent = Color3.fromRGB(240, 102, 192),
		AccentSecondary = Color3.fromRGB(148, 102, 248),
		AccentSoft = Color3.fromRGB(40, 20, 42),
		Glow = Color3.fromRGB(248, 128, 212),
	},
}

local BaseTheme = {
	BgDark = Color3.fromRGB(9, 9, 11),
	BgSurface = Color3.fromRGB(14, 14, 17),
	Sidebar = Color3.fromRGB(12, 12, 15),
	Card = Color3.fromRGB(19, 19, 23),
	CardHover = Color3.fromRGB(27, 27, 33),
	Stroke = Color3.fromRGB(38, 38, 46),
	StrokeBright = Color3.fromRGB(66, 66, 78),
	Text = Color3.fromRGB(246, 246, 250),
	SubText = Color3.fromRGB(162, 162, 174),
	Muted = Color3.fromRGB(106, 106, 118),
	Success = Color3.fromRGB(46, 213, 135),
	Warning = Color3.fromRGB(250, 186, 60),
	Danger = Color3.fromRGB(235, 78, 92),
}

local FontHeavy = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy)
local FontBold = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local FontSemi = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold)
local FontMed = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)

export type LocalizedText = string | { id: string, en: string }

local function resolveText(val: LocalizedText?, lang: string): string
	if val == nil then
		return ""
	end
	if typeof(val) == "table" then
		return (val :: any)[lang] or (val :: any).en or (val :: any).id or ""
	end
	return tostring(val)
end

local function flattenQuery(val: LocalizedText?): string
	if val == nil then
		return ""
	end
	if typeof(val) == "table" then
		return tostring((val :: any).id or "") .. " " .. tostring((val :: any).en or "")
	end
	return tostring(val)
end

local function create(className: string, props: { [string]: any }, children: { Instance }?): any
	local inst = Instance.new(className)
	local parent = props.Parent
	for k, v in pairs(props) do
		if k ~= "Parent" then
			inst[k] = v
		end
	end
	if children then
		for _, child in ipairs(children) do
			child.Parent = inst
		end
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function tween(inst: Instance, duration: number, goal: { [string]: any }, style: Enum.EasingStyle?, dir: Enum.EasingDirection?)
	local tw = TweenService:Create(
		inst,
		TweenInfo.new(duration, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
		goal
	)
	tw:Play()
	return tw
end

local function isPointer(input: InputObject): boolean
	return input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch
end

local function isMotion(input: InputObject): boolean
	return input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch
end

local IS_TOUCH_ONLY = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local function bindCardHover(
	target: GuiObject,
	stroke: UIStroke?,
	getNormalBg: () -> Color3,
	getHoverBg: () -> Color3,
	getNormalStroke: (() -> (Color3, number))?,
	getHoverStroke: (() -> (Color3, number))?
)
	if IS_TOUCH_ONLY then
		return
	end
	target.MouseEnter:Connect(function()
		tween(target, 0.16, { BackgroundColor3 = getHoverBg() })
		if stroke and getHoverStroke then
			local col, tr = getHoverStroke()
			tween(stroke, 0.16, { Color = col, Transparency = tr })
		end
	end)
	target.MouseLeave:Connect(function()
		tween(target, 0.18, { BackgroundColor3 = getNormalBg() })
		if stroke and getNormalStroke then
			local col, tr = getNormalStroke()
			tween(stroke, 0.18, { Color = col, Transparency = tr })
		end
	end)
end

local function buildVectorIcon(kind: string, parent: Instance, initialColor: Color3): (Frame, (Color3) -> ())
	local host = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 14, 0.5, 0),
		Size = UDim2.fromOffset(16, 16),
		BackgroundTransparency = 1,
		Parent = parent,
	})

	local colorTargets: { { Inst: Instance, Prop: string } } = {}
	local function track(inst: Instance, prop: string)
		table.insert(colorTargets, { Inst = inst, Prop = prop })
	end

	if kind == "grid" then
		local coords = {
			UDim2.fromOffset(1, 1),
			UDim2.fromOffset(9, 1),
			UDim2.fromOffset(1, 9),
			UDim2.fromOffset(9, 9),
		}
		for _, pos in ipairs(coords) do
			local cell = create("Frame", {
				Position = pos,
				Size = UDim2.fromOffset(6, 6),
				BackgroundColor3 = initialColor,
				BorderSizePixel = 0,
				Parent = host,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 2) }),
			})
			track(cell, "BackgroundColor3")
		end
	elseif kind == "sliders" then
		local rows = { { y = 3, x = 10 }, { y = 8, x = 4 }, { y = 13, x = 12 } }
		for _, r in ipairs(rows) do
			local line = create("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.fromOffset(1, r.y),
				Size = UDim2.fromOffset(14, 2),
				BackgroundColor3 = initialColor,
				BackgroundTransparency = 0.35,
				BorderSizePixel = 0,
				Parent = host,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})
			local dot = create("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(r.x, r.y),
				Size = UDim2.fromOffset(5, 5),
				BackgroundColor3 = initialColor,
				BorderSizePixel = 0,
				Parent = host,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})
			track(line, "BackgroundColor3")
			track(dot, "BackgroundColor3")
		end
	elseif kind == "search" then
		host.Position = UDim2.new(0, 10, 0.5, 0)
		local ring = create("Frame", {
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.fromOffset(9, 9),
			BackgroundTransparency = 1,
			Parent = host,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		local st = create("UIStroke", {
			Color = initialColor,
			Thickness = 1.5,
			Parent = ring,
		})
		local handle = create("Frame", {
			Position = UDim2.fromOffset(9, 10),
			Size = UDim2.fromOffset(5, 1.6),
			Rotation = 45,
			BackgroundColor3 = initialColor,
			BorderSizePixel = 0,
			Parent = host,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		track(st, "Color")
		track(handle, "BackgroundColor3")
	elseif kind == "info" then
		local ring = create("Frame", {
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.fromOffset(14, 14),
			BackgroundTransparency = 1,
			Parent = host,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		local st = create("UIStroke", {
			Color = initialColor,
			Thickness = 1.5,
			Parent = ring,
		})
		local lbl = create("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			FontFace = FontHeavy,
			Text = "i",
			TextSize = 10,
			TextColor3 = initialColor,
			Parent = ring,
		})
		track(st, "Color")
		track(lbl, "TextColor3")
	elseif kind == "discord" then
		local visor = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(15, 11),
			BackgroundColor3 = initialColor,
			BorderSizePixel = 0,
			Parent = host,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, 4) }),
		})
		create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(5, 5),
			Size = UDim2.fromOffset(3, 3),
			BackgroundColor3 = BaseTheme.BgDark,
			BorderSizePixel = 0,
			Parent = visor,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(10, 5),
			Size = UDim2.fromOffset(3, 3),
			BackgroundColor3 = BaseTheme.BgDark,
			BorderSizePixel = 0,
			Parent = visor,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		track(visor, "BackgroundColor3")
	else
		local diamond = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(8, 8),
			Rotation = 45,
			BackgroundColor3 = initialColor,
			BorderSizePixel = 0,
			Parent = host,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, 2) }),
		})
		track(diamond, "BackgroundColor3")
	end

	local function setColor(col: Color3)
		for _, item in ipairs(colorTargets) do
			(item.Inst :: any)[item.Prop] = col
		end
	end

	return host, setColor
end

local function spawnRipple(container: GuiObject, color: Color3)
	local absSize = container.AbsoluteSize
	local maxDim = math.max(absSize.X, absSize.Y) * 1.9

	local circle = create("Frame", {
		Name = "Ripple",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(0, 0),
		BackgroundColor3 = color,
		BackgroundTransparency = 0.80,
		BorderSizePixel = 0,
		ZIndex = container.ZIndex + 3,
		Parent = container,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	local tw = tween(circle, 0.38, {
		Size = UDim2.fromOffset(maxDim, maxDim),
		BackgroundTransparency = 1,
	}, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

	tw.Completed:Connect(function()
		if circle.Parent then
			circle:Destroy()
		end
	end)
end

local function bindDrag(
	handle: GuiObject,
	target: GuiObject,
	onTap: (() -> ())?,
	clampToViewport: boolean?,
	connBucket: { RBXScriptConnection }?
)
	local dragging = false
	local activeInput: InputObject? = nil
	local startCursor = Vector2.zero
	local startPos = UDim2.new()
	local maxDelta = 0

	handle.InputBegan:Connect(function(input: InputObject)
		if not isPointer(input) or dragging then
			return
		end
		dragging = true
		activeInput = input
		maxDelta = 0
		startCursor = Vector2.new(input.Position.X, input.Position.Y)
		startPos = target.Position

		local releaseConn: RBXScriptConnection?
		releaseConn = input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End or input.UserInputState == Enum.UserInputState.Cancel then
				if dragging and activeInput == input then
					dragging = false
					activeInput = nil
					if maxDelta < 9 and onTap then
						onTap()
					end
				end
				if releaseConn then
					releaseConn:Disconnect()
				end
			end
		end)
	end)

	local moveConn = UserInputService.InputChanged:Connect(function(input: InputObject)
		if not dragging or not activeInput then
			return
		end
		local isSameTouch = (activeInput.UserInputType == Enum.UserInputType.Touch and input == activeInput)
		local isMouseMove = (activeInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement)
		if not (isSameTouch or isMouseMove) then
			return
		end

		local now = Vector2.new(input.Position.X, input.Position.Y)
		local delta = now - startCursor
		maxDelta = math.max(maxDelta, delta.Magnitude)

		if clampToViewport and Workspace.CurrentCamera then
			local vp = Workspace.CurrentCamera.ViewportSize
			local sz = target.AbsoluteSize
			local ap = target.AnchorPoint
			local margin = 8

			local rawX = startPos.X.Scale * vp.X + startPos.X.Offset + delta.X
			local rawY = startPos.Y.Scale * vp.Y + startPos.Y.Offset + delta.Y

			local minX = margin + ap.X * sz.X
			local maxX = math.max(minX, vp.X - margin - (1 - ap.X) * sz.X)
			local minY = margin + ap.Y * sz.Y
			local maxY = math.max(minY, vp.Y - margin - (1 - ap.Y) * sz.Y)

			local clampedX = math.clamp(rawX, minX, maxX)
			local clampedY = math.clamp(rawY, minY, maxY)

			target.Position = UDim2.new(
				startPos.X.Scale,
				clampedX - startPos.X.Scale * vp.X,
				startPos.Y.Scale,
				clampedY - startPos.Y.Scale * vp.Y
			)
		else
			target.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)

	if connBucket then
		table.insert(connBucket, moveConn)
	end
end

local Raelhub = {}

export type WindowConfig = {
	Title: string?,
	Author: string?,
	Version: string?,
	Theme: string?,
	Language: string?,
	DiscordUrl: string?,
	LogoAssetId: string?,
	Snow: boolean?,
	ScalePercent: number?,
	ToggleKey: Enum.KeyCode?,
}

function Raelhub.CreateWindow(config: WindowConfig?)
	local cfg = config or {}
	local titleText = cfg.Title or "Raelhub"
	local authorText = cfg.Author or "Made by Realx13"
	local versionText = cfg.Version or "v2.7"
	local discordUrl = cfg.DiscordUrl or DEFAULT_DISCORD_URL
	local discordShort = string.gsub(discordUrl, "^https?://", "")
	local toggleKey = cfg.ToggleKey or Enum.KeyCode.RightControl
	local snowEnabled = (cfg.Snow ~= false)

	local detectedLang = "id"
	pcall(function()
		local loc = string.lower(LocalizationService.RobloxLocaleId or "")
		if loc ~= "" and not string.find(loc, "id", 1, true) then
			detectedLang = "en"
		end
	end)
	local currentLang = (cfg.Language == "en" or cfg.Language == "id") and (cfg.Language :: string) or detectedLang

	local activePaletteName = (cfg.Theme and Palettes[cfg.Theme]) and cfg.Theme or "Obsidian Mono"
	local palette = Palettes[activePaletteName]
	local logoAssetOverride = (typeof(cfg.LogoAssetId) == "string" and cfg.LogoAssetId ~= "") and cfg.LogoAssetId or nil
	local logoContent: Content?, logoEditable: EditableImage? = nil, nil
	if not logoAssetOverride then
		logoContent, logoEditable = createEmbeddedLogoContent()
	end
	local hasRealLogo = (logoAssetOverride ~= nil) or (logoContent ~= nil)

	local connections: { RBXScriptConnection } = {}
	local themeListeners: { (typeof(palette)) -> () } = {}
	local langListeners: { (string) -> () } = {}
	local subtleGradients: { UIGradient } = {}
	local searchableItems: { { Frame: GuiObject, Query: string } } = {}
	local tabs: { any } = {}
	local activeTab: any = nil
	local isOpen = true

	local isMobileOnly = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
	local autoScale = 1
	local userScaleMult = math.clamp((cfg.ScalePercent or 100) / 100, 0.70, 1.45)

	local function effectiveScale(): number
		return autoScale * userScaleMult
	end

	local function onThemeChange(fn: (typeof(palette)) -> ())
		table.insert(themeListeners, fn)
		fn(palette)
	end

	local function applyPalette(name: string)
		local nextPal = Palettes[name]
		if not nextPal then
			return
		end
		activePaletteName = name
		palette = nextPal
		for _, fn in ipairs(themeListeners) do
			fn(palette)
		end
	end

	local function onLangChange(fn: (string) -> ())
		table.insert(langListeners, fn)
		fn(currentLang)
	end

	local function applyLanguage(langCode: string)
		local norm = (string.lower(langCode) == "en" or string.lower(langCode) == "english") and "en" or "id"
		if currentLang == norm then
			return
		end
		currentLang = norm
		for _, fn in ipairs(langListeners) do
			fn(currentLang)
		end
	end

	local screenGui = create("ScreenGui", {
		Name = GUI_NAME,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = false,
		Parent = GuiHost,
	})

	-- =========================================================
	-- FLOATING GLASS DOCK CAPSULE (Theme-Synced + Hover)
	-- =========================================================
	local floatDock = create("TextButton", {
		Name = "FloatingDock",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -18, 0, 12),
		Size = UDim2.fromOffset(148, 46),
		BackgroundColor3 = BaseTheme.BgDark,
		BackgroundTransparency = 0.06,
		Text = "",
		AutoButtonColor = false,
		ClipsDescendants = true,
		Visible = false,
		Parent = screenGui,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	local dockScale = create("UIScale", { Scale = 0.85, Parent = floatDock })

	local dockStroke = create("UIStroke", {
		Thickness = 1.25,
		Color = Color3.new(1, 1, 1),
		Transparency = 0.32,
		Parent = floatDock,
	})
	local dockAurora = create("UIGradient", { Rotation = 25, Parent = dockStroke })
	table.insert(subtleGradients, dockAurora)

	local dockBadge = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 6, 0.5, 0),
		Size = UDim2.fromOffset(34, 34),
		BackgroundColor3 = hasRealLogo and Color3.fromRGB(30, 32, 42) or Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = floatDock,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		create("UIStroke", { Color = BaseTheme.StrokeBright, Transparency = 0.30, Thickness = 1 }),
	})

	local dockBadgeGrad: UIGradient? = nil
	local dockLogoApplied = false
	if hasRealLogo then
		local dockLogoImg = create("ImageLabel", {
			Name = "DockWingedRLogo",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(26, 26),
			BackgroundTransparency = 1,
			ScaleType = Enum.ScaleType.Fit,
			Parent = dockBadge,
		})
		if logoAssetOverride then
			dockLogoImg.Image = logoAssetOverride
			dockLogoApplied = true
		elseif logoContent then
			local okSet = pcall(function()
				dockLogoImg.ImageContent = logoContent
			end)
			dockLogoApplied = okSet
			if not okSet then
				dockLogoImg:Destroy()
			end
		end
	end
	if not dockLogoApplied then
		dockBadge.BackgroundColor3 = Color3.new(1, 1, 1)
		dockBadgeGrad = create("UIGradient", { Rotation = 45, Parent = dockBadge })
		create("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			FontFace = FontHeavy,
			Text = "RH",
			TextSize = 12,
			TextColor3 = BaseTheme.Text,
			Parent = dockBadge,
		})
	end

	local dockBrandLabel = create("TextLabel", {
		Position = UDim2.fromOffset(47, 7),
		Size = UDim2.fromOffset(74, 16),
		BackgroundTransparency = 1,
		FontFace = FontHeavy,
		RichText = true,
		Text = formatBrandRichText(titleText, palette),
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = BaseTheme.Text,
		Parent = floatDock,
	})

	local dockStateText = create("TextLabel", {
		Position = UDim2.fromOffset(47, 23),
		Size = UDim2.fromOffset(78, 14),
		BackgroundTransparency = 1,
		FontFace = FontSemi,
		Text = "Buka Menu",
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = BaseTheme.SubText,
		Parent = floatDock,
	})

	local dockDot = create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -13, 0.5, 0),
		Size = UDim2.fromOffset(7, 7),
		BackgroundColor3 = palette.Accent,
		BorderSizePixel = 0,
		Parent = floatDock,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	floatDock.MouseEnter:Connect(function()
		tween(floatDock, 0.16, { BackgroundColor3 = BaseTheme.BgSurface })
		tween(dockStroke, 0.16, { Transparency = 0.08 })
		tween(dockStateText, 0.16, { TextColor3 = BaseTheme.Text })
	end)
	floatDock.MouseLeave:Connect(function()
		tween(floatDock, 0.18, { BackgroundColor3 = BaseTheme.BgDark })
		tween(dockStroke, 0.18, { Transparency = 0.32 })
		tween(dockStateText, 0.18, { TextColor3 = BaseTheme.SubText })
	end)

	-- =========================================================
	-- MAIN WINDOW SHELL (Refined Glass Depth + Subtle Accent Highlight)
	-- =========================================================
	local windowWrap = create("Frame", {
		Name = "WindowWrap",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(724, 464),
		BackgroundTransparency = 1,
		Parent = screenGui,
	})

	local windowScale = create("UIScale", {
		Scale = 1,
		Parent = windowWrap,
	})

	-- Soft Ambient Shadow / Halo (Calmer, non-distracting)
	local ambientGlow = create("Frame", {
		Name = "AmbientGlow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(1, 16, 1, 16),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.91,
		BorderSizePixel = 0,
		ZIndex = 0,
		Parent = windowWrap,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 20) }),
	})
	local ambientGrad = create("UIGradient", { Rotation = 35, Parent = ambientGlow })
	table.insert(subtleGradients, ambientGrad)

	local mainWindow = create("Frame", {
		Name = "MainWindow",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.04,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 1,
		Parent = windowWrap,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 14) }),
		create("UIGradient", {
			Rotation = 135,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, BaseTheme.BgSurface),
				ColorSequenceKeypoint.new(0.5, BaseTheme.BgDark),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(7, 7, 9)),
			}),
		}),
	})

	local mainStroke = create("UIStroke", {
		Thickness = 1.2,
		Color = Color3.new(1, 1, 1),
		Transparency = 0.42,
		Parent = mainWindow,
	})
	local mainAurora = create("UIGradient", { Rotation = 20, Parent = mainStroke })
	table.insert(subtleGradients, mainAurora)

	-- Subtle Glass Top Specular Edge
	local topGlassLine = create("Frame", {
		Name = "TopGlassLine",
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.55,
		BorderSizePixel = 0,
		ZIndex = 5,
		Parent = mainWindow,
	})
	local topGlassGrad = create("UIGradient", {
		Rotation = 0,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.25, 0.2),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(0.75, 0.2),
			NumberSequenceKeypoint.new(1, 1),
		}),
		Parent = topGlassLine,
	})

	-- =========================================================
	-- POOLED SNOW PARTICLE LAYER (Moved BEHIND content: ZIndex = 1)
	-- =========================================================
	local snowLayer = create("Frame", {
		Name = "SnowLayer",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Active = false,
		Visible = snowEnabled,
		ZIndex = 1,
		Parent = mainWindow,
	})
	pcall(function()
		(snowLayer :: any).Interactable = false
	end)

	local SNOW_COUNT = isMobileOnly and 24 or 42
	local snowPool: {
		{
			Node: Frame,
			BaseX: number,
			Y: number,
			Speed: number,
			Amp: number,
			Freq: number,
			Phase: number,
			Tinted: boolean,
		}
	} = {}

	for i = 1, SNOW_COUNT do
		local tier = (i % 3)
		local pxSize = (tier == 0 and math.random(4, 6)) or (tier == 1 and math.random(3, 4)) or math.random(2, 3)
		local alpha = (tier == 0 and (0.42 + math.random() * 0.14))
			or (tier == 1 and (0.58 + math.random() * 0.14))
			or (0.72 + math.random() * 0.12)
		local speed = (tier == 0 and (0.14 + math.random() * 0.05))
			or (tier == 1 and (0.09 + math.random() * 0.04))
			or (0.05 + math.random() * 0.03)
		local isTinted = (i % 3 == 0)

		local bx = math.random()
		local by = math.random()

		local flake = create("Frame", {
			Name = "Flake_" .. tostring(i),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(bx, by),
			Size = UDim2.fromOffset(pxSize, pxSize),
			BackgroundColor3 = isTinted and palette.Glow or Color3.fromRGB(235, 244, 255),
			BackgroundTransparency = alpha,
			BorderSizePixel = 0,
			Active = false,
			Parent = snowLayer,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})

		table.insert(snowPool, {
			Node = flake,
			BaseX = bx,
			Y = by,
			Speed = speed,
			Amp = 0.012 + math.random() * 0.022,
			Freq = 1.0 + math.random() * 1.4,
			Phase = math.random() * 6.283,
			Tinted = isTinted,
		})
	end

	-- =========================================================
	-- SLIM, CLEAN HEADER BAR (52px — Spacious & Balanced)
	-- =========================================================
	local TOPBAR_H = 52
	local FOOTER_H = 30

	local topBar = create("Frame", {
		Name = "TopBar",
		Size = UDim2.new(1, 0, 0, TOPBAR_H),
		BackgroundColor3 = BaseTheme.Sidebar,
		BackgroundTransparency = 0.16,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = mainWindow,
	})

	local topDivider = create("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.65,
		BorderSizePixel = 0,
		Parent = topBar,
	})
	local topDividerGrad = create("UIGradient", { Rotation = 0, Parent = topDivider })

	-- Real Winged-R Logo Container (Compact & Crisp)
	local logoBox = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 14, 0.5, 0),
		Size = UDim2.fromOffset(34, 34),
		BackgroundColor3 = hasRealLogo and Color3.fromRGB(30, 32, 42) or Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = topBar,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 9) }),
	})

	local logoBoxStroke = create("UIStroke", {
		Color = palette.Accent,
		Transparency = 0.35,
		Thickness = 1.15,
		Parent = logoBox,
	})

	local logoGrad: UIGradient? = nil
	local topLogoApplied = false
	if hasRealLogo then
		local topLogoImg = create("ImageLabel", {
			Name = "WingedRLogo",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(28, 28),
			BackgroundTransparency = 1,
			ScaleType = Enum.ScaleType.Fit,
			Parent = logoBox,
		})
		if logoAssetOverride then
			topLogoImg.Image = logoAssetOverride
			topLogoApplied = true
		elseif logoContent then
			local okSet = pcall(function()
				topLogoImg.ImageContent = logoContent
			end)
			topLogoApplied = okSet
			if not okSet then
				topLogoImg:Destroy()
			end
		end
	end
	if not topLogoApplied then
		logoBox.BackgroundColor3 = Color3.new(1, 1, 1)
		logoGrad = create("UIGradient", { Rotation = 45, Parent = logoBox })
		create("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			FontFace = FontHeavy,
			Text = "RH",
			TextSize = 13,
			TextColor3 = BaseTheme.Text,
			Parent = logoBox,
		})
	end

	-- Theme-Synced Wordmark + Version Pill (Single clean row)
	local titleRow = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 58, 0.5, 0),
		Size = UDim2.fromOffset(240, 24),
		BackgroundTransparency = 1,
		Parent = topBar,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	local topBrandLabel = create("TextLabel", {
		LayoutOrder = 1,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 24),
		BackgroundTransparency = 1,
		FontFace = FontHeavy,
		RichText = true,
		Text = formatBrandRichText(titleText, palette),
		TextSize = 18,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Color3.new(1, 1, 1),
		Parent = titleRow,
	})

	create("TextLabel", {
		LayoutOrder = 2,
		Size = UDim2.fromOffset(40, 18),
		BackgroundColor3 = BaseTheme.Card,
		FontFace = FontBold,
		Text = versionText,
		TextSize = 10,
		TextColor3 = BaseTheme.SubText,
		Parent = titleRow,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		create("UIStroke", { Color = BaseTheme.Stroke, Thickness = 1 }),
	})

	-- Quick Language Switcher Pill on TopBar (Smooth Sliding Thumb)
	local langPill = create("Frame", {
		Name = "LangSwitcher",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -94, 0.5, 0),
		Size = UDim2.fromOffset(78, 28),
		BackgroundColor3 = BaseTheme.Card,
		BorderSizePixel = 0,
		Parent = topBar,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		create("UIStroke", { Color = BaseTheme.Stroke, Thickness = 1 }),
	})

	local langActiveThumb = create("Frame", {
		Name = "ActiveThumb",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = (currentLang == "id") and UDim2.new(0, 3, 0.5, 0) or UDim2.new(1, -38, 0.5, 0),
		Size = UDim2.fromOffset(35, 22),
		BackgroundColor3 = palette.Accent,
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = langPill,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	local idBtn = create("TextButton", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 3, 0.5, 0),
		Size = UDim2.fromOffset(35, 22),
		BackgroundTransparency = 1,
		FontFace = FontHeavy,
		Text = "ID",
		TextSize = 11,
		TextStrokeTransparency = 1,
		TextColor3 = (currentLang == "id") and BaseTheme.BgDark or BaseTheme.SubText,
		AutoButtonColor = false,
		ZIndex = 3,
		Parent = langPill,
	})

	local enBtn = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -3, 0.5, 0),
		Size = UDim2.fromOffset(35, 22),
		BackgroundTransparency = 1,
		FontFace = FontHeavy,
		Text = "EN",
		TextSize = 11,
		TextStrokeTransparency = 1,
		TextColor3 = (currentLang == "en") and BaseTheme.BgDark or BaseTheme.SubText,
		AutoButtonColor = false,
		ZIndex = 3,
		Parent = langPill,
	})

	local minBtn = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -50, 0.5, 0),
		Size = UDim2.fromOffset(30, 30),
		BackgroundColor3 = BaseTheme.Card,
		FontFace = FontHeavy,
		Text = "—",
		TextSize = 13,
		TextColor3 = BaseTheme.SubText,
		AutoButtonColor = false,
		ClipsDescendants = true,
		Parent = topBar,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 8) }),
	})
	local minStroke = create("UIStroke", { Color = BaseTheme.Stroke, Thickness = 1, Parent = minBtn })
	bindCardHover(
		minBtn,
		minStroke,
		function() return BaseTheme.Card end,
		function() return BaseTheme.CardHover end,
		function() return BaseTheme.Stroke, 0 end,
		function() return BaseTheme.StrokeBright, 0 end
	)
	minBtn.MouseEnter:Connect(function()
		tween(minBtn, 0.14, { TextColor3 = BaseTheme.Text })
	end)
	minBtn.MouseLeave:Connect(function()
		tween(minBtn, 0.16, { TextColor3 = BaseTheme.SubText })
	end)

	local closeBtn = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(30, 30),
		BackgroundColor3 = BaseTheme.Card,
		FontFace = FontBold,
		Text = "×",
		TextSize = 18,
		TextColor3 = BaseTheme.SubText,
		AutoButtonColor = false,
		ClipsDescendants = true,
		Parent = topBar,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 8) }),
	})
	local closeStroke = create("UIStroke", { Color = BaseTheme.Stroke, Thickness = 1, Parent = closeBtn })
	closeBtn.MouseEnter:Connect(function()
		tween(closeBtn, 0.14, { BackgroundColor3 = Color3.fromRGB(52, 20, 26), TextColor3 = BaseTheme.Danger })
		tween(closeStroke, 0.14, { Color = BaseTheme.Danger, Transparency = 0.2 })
	end)
	closeBtn.MouseLeave:Connect(function()
		tween(closeBtn, 0.16, { BackgroundColor3 = BaseTheme.Card, TextColor3 = BaseTheme.SubText })
		tween(closeStroke, 0.16, { Color = BaseTheme.Stroke, Transparency = 0 })
	end)

	-- =========================================================
	-- LEFT SIDEBAR (Search + Tabs + Discord + Player Profile)
	-- =========================================================
	local SIDEBAR_W = 196

	local sidebarPane = create("Frame", {
		Name = "SidebarPane",
		Position = UDim2.fromOffset(0, TOPBAR_H),
		Size = UDim2.new(0, SIDEBAR_W, 1, -(TOPBAR_H + FOOTER_H)),
		BackgroundColor3 = BaseTheme.Sidebar,
		BackgroundTransparency = 0.18,
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = mainWindow,
	}, {
		create("Frame", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.fromScale(1, 0),
			Size = UDim2.new(0, 1, 1, 0),
			BackgroundColor3 = BaseTheme.Stroke,
			BackgroundTransparency = 0.35,
			BorderSizePixel = 0,
		}),
	})

	local searchWrap = create("Frame", {
		Position = UDim2.fromOffset(12, 12),
		Size = UDim2.new(1, -24, 0, 34),
		BackgroundColor3 = BaseTheme.Card,
		BorderSizePixel = 0,
		Parent = sidebarPane,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 9) }),
	})
	local searchStroke = create("UIStroke", {
		Color = BaseTheme.Stroke,
		Thickness = 1,
		Parent = searchWrap,
	})

	local _, setSearchIconColor = buildVectorIcon("search", searchWrap, BaseTheme.Muted)

	local searchInput = create("TextBox", {
		Position = UDim2.fromOffset(32, 0),
		Size = UDim2.new(1, -40, 1, 0),
		BackgroundTransparency = 1,
		FontFace = FontMed,
		PlaceholderText = "Cari menu...",
		PlaceholderColor3 = BaseTheme.Muted,
		Text = "",
		TextSize = 12,
		TextColor3 = BaseTheme.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		Parent = searchWrap,
	})

	local tabList = create("ScrollingFrame", {
		Name = "TabList",
		Position = UDim2.fromOffset(0, 52),
		Size = UDim2.new(1, -1, 1, -168),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = BaseTheme.Stroke,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Parent = sidebarPane,
	}, {
		create("UIPadding", {
			PaddingTop = UDim.new(0, 4),
			PaddingBottom = UDim.new(0, 8),
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 12),
		}),
		create("UIListLayout", {
			Padding = UDim.new(0, 5),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	-- Quick Join Discord Button in Sidebar (with Hover)
	local DISCORD_BLURPLE = Color3.fromRGB(88, 101, 242)
	local DISCORD_SOFT = Color3.fromRGB(22, 24, 42)
	local DISCORD_HOVER = Color3.fromRGB(30, 34, 58)

	local discordSideBtn = create("TextButton", {
		Name = "JoinDiscordBtn",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -70),
		Size = UDim2.new(1, -24, 0, 40),
		BackgroundColor3 = DISCORD_SOFT,
		Text = "",
		AutoButtonColor = false,
		ClipsDescendants = true,
		Parent = sidebarPane,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 10) }),
	})
	local discordStroke = create("UIStroke", {
		Color = DISCORD_BLURPLE,
		Transparency = 0.40,
		Thickness = 1,
		Parent = discordSideBtn,
	})
	bindCardHover(
		discordSideBtn,
		discordStroke,
		function() return DISCORD_SOFT end,
		function() return DISCORD_HOVER end,
		function() return DISCORD_BLURPLE, 0.40 end,
		function() return DISCORD_BLURPLE, 0.05 end
	)

	local dIconHost, _ = buildVectorIcon("discord", discordSideBtn, Color3.fromRGB(145, 158, 255))
	dIconHost.Position = UDim2.new(0, 12, 0.5, 0)

	local discordSideTitle = create("TextLabel", {
		Position = UDim2.fromOffset(35, 5),
		Size = UDim2.new(1, -42, 0, 15),
		BackgroundTransparency = 1,
		FontFace = FontBold,
		Text = "Gabung Discord",
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = BaseTheme.Text,
		Parent = discordSideBtn,
	})

	create("TextLabel", {
		Position = UDim2.fromOffset(35, 20),
		Size = UDim2.new(1, -42, 0, 14),
		BackgroundTransparency = 1,
		FontFace = FontMed,
		Text = discordShort,
		TextSize = 10,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Color3.fromRGB(165, 176, 255),
		Parent = discordSideBtn,
	})

	-- Dynamic Player Avatar Card
	local userCard = create("Frame", {
		Name = "PlayerProfileCard",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -10),
		Size = UDim2.new(1, -24, 0, 52),
		BackgroundColor3 = BaseTheme.Card,
		BorderSizePixel = 0,
		Parent = sidebarPane,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 10) }),
		create("UIStroke", { Color = BaseTheme.Stroke, Transparency = 0.2, Thickness = 1 }),
	})

	local avatarWrap = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 9, 0.5, 0),
		Size = UDim2.fromOffset(34, 34),
		BackgroundColor3 = BaseTheme.BgDark,
		BorderSizePixel = 0,
		Parent = userCard,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	local avatarStroke = create("UIStroke", {
		Color = palette.Accent,
		Transparency = 0.25,
		Thickness = 1.4,
		Parent = avatarWrap,
	})

	local avatarImg = create("ImageLabel", {
		Name = "PlayerHeadshot",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Image = getPlayerHeadshot(LocalPlayer.UserId),
		ScaleType = Enum.ScaleType.Crop,
		Parent = avatarWrap,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	task.spawn(function()
		local ok, content = pcall(
			Players.GetUserThumbnailAsync,
			Players,
			LocalPlayer.UserId,
			Enum.ThumbnailType.HeadShot,
			Enum.ThumbnailSize.Size150x150
		)
		if ok and typeof(content) == "string" and content ~= "" and avatarImg.Parent then
			avatarImg.Image = content
		end
	end)

	create("Frame", {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, 1, 1, 1),
		Size = UDim2.fromOffset(10, 10),
		BackgroundColor3 = BaseTheme.Success,
		BorderSizePixel = 0,
		Parent = avatarWrap,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		create("UIStroke", { Color = BaseTheme.Card, Thickness = 2 }),
	})

	create("TextLabel", {
		Position = UDim2.fromOffset(51, 9),
		Size = UDim2.new(1, -58, 0, 17),
		BackgroundTransparency = 1,
		FontFace = FontBold,
		Text = LocalPlayer.DisplayName,
		TextSize = 12,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = BaseTheme.Text,
		Parent = userCard,
	})

	local userSubLabel = create("TextLabel", {
		Position = UDim2.fromOffset(51, 26),
		Size = UDim2.new(1, -58, 0, 15),
		BackgroundTransparency = 1,
		FontFace = FontSemi,
		Text = "@" .. LocalPlayer.Name,
		TextSize = 10,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = palette.Accent,
		Parent = userCard,
	})

	-- =========================================================
	-- RIGHT CONTENT AREA + TELEMETRY FOOTER
	-- =========================================================
	local contentArea = create("Frame", {
		Name = "ContentArea",
		Position = UDim2.fromOffset(SIDEBAR_W, TOPBAR_H),
		Size = UDim2.new(1, -SIDEBAR_W, 1, -(TOPBAR_H + FOOTER_H)),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = mainWindow,
	})

	local pageHeading = create("TextLabel", {
		Position = UDim2.fromOffset(18, 12),
		Size = UDim2.new(1, -36, 0, 22),
		BackgroundTransparency = 1,
		FontFace = FontHeavy,
		Text = "",
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = BaseTheme.Text,
		Parent = contentArea,
	})

	local pagesContainer = create("Frame", {
		Position = UDim2.fromOffset(0, 38),
		Size = UDim2.new(1, 0, 1, -38),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = contentArea,
	})

	-- FooterBar (Author Left • Live FPS/Ping Center • Shortcut Right)
	local footerBar = create("Frame", {
		Name = "FooterBar",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, FOOTER_H),
		BackgroundColor3 = BaseTheme.Sidebar,
		BackgroundTransparency = 0.12,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = mainWindow,
	}, {
		create("Frame", {
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = BaseTheme.Stroke,
			BackgroundTransparency = 0.35,
			BorderSizePixel = 0,
		}),
	})

	local footerLeftLabel = create("TextLabel", {
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(0.38, 0, 1, 0),
		BackgroundTransparency = 1,
		FontFace = FontSemi,
		Text = titleText .. "  •  " .. authorText,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = BaseTheme.SubText,
		Parent = footerBar,
	})

	-- Live FPS & Ping Telemetry moved cleanly into FooterBar
	local statsWrap = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.52, 0.5),
		Size = UDim2.fromOffset(130, 20),
		BackgroundTransparency = 1,
		Parent = footerBar,
	})

	local statsDot = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.fromOffset(6, 6),
		BackgroundColor3 = BaseTheme.Success,
		BorderSizePixel = 0,
		Parent = statsWrap,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	local statsText = create("TextLabel", {
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -12, 1, 0),
		BackgroundTransparency = 1,
		FontFace = FontBold,
		Text = "60 FPS • -- ms",
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = BaseTheme.SubText,
		Parent = statsWrap,
	})

	local footerRightLabel = create("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -14, 0, 0),
		Size = UDim2.new(0.32, 0, 1, 0),
		BackgroundTransparency = 1,
		FontFace = FontMed,
		Text = "",
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Right,
		TextColor3 = BaseTheme.Muted,
		Parent = footerBar,
	})

	-- =========================================================
	-- SLIDE-IN GLASS TOAST STACK
	-- =========================================================
	local toastStack = create("Frame", {
		Name = "ToastStack",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -18, 1, -18),
		Size = UDim2.fromOffset(286, 260),
		BackgroundTransparency = 1,
		Parent = screenGui,
	}, {
		create("UIListLayout", {
			Padding = UDim.new(0, 8),
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})
	local toastScale = create("UIScale", { Scale = 1, Parent = toastStack })

	-- Smart Device-Aware Responsive Scale
	local function syncScale()
		local cam = Workspace.CurrentCamera
		if not cam then
			return
		end
		local vp = cam.ViewportSize
		if vp.X <= 0 or vp.Y <= 0 then
			return
		end

		if isMobileOnly or vp.Y < 560 then
			autoScale = math.clamp(math.min(vp.X / 880, vp.Y / 535), 0.56, 0.94)
		else
			autoScale = math.clamp(math.min(vp.X / 1380, vp.Y / 800), 0.86, 1.28)
		end

		local eff = effectiveScale()
		toastScale.Scale = math.clamp(eff, 0.72, 1.18)
		if isOpen then
			windowScale.Scale = eff
		else
			dockScale.Scale = math.clamp(eff, 0.68, 1.18)
		end
	end

	syncScale()
	if Workspace.CurrentCamera then
		table.insert(connections, Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(syncScale))
	end
	table.insert(connections, Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
		if Workspace.CurrentCamera then
			syncScale()
			table.insert(connections, Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(syncScale))
		end
	end))

	local function refreshShellLang()
		local isId = (currentLang == "id")
		tween(langActiveThumb, 0.22, {
			Position = isId and UDim2.new(0, 3, 0.5, 0) or UDim2.new(1, -38, 0.5, 0),
			BackgroundColor3 = palette.Accent,
		})
		tween(idBtn, 0.18, {
			TextColor3 = isId and BaseTheme.BgDark or BaseTheme.SubText,
		})
		tween(enBtn, 0.18, {
			TextColor3 = (not isId) and BaseTheme.BgDark or BaseTheme.SubText,
		})

		discordSideTitle.Text = isId and "Gabung Discord" or "Join Discord"
		searchInput.PlaceholderText = isId and "Cari menu..." or "Search menu..."
		dockStateText.Text = isId and "Buka Menu" or "Open Menu"

		if isMobileOnly then
			footerRightLabel.Text = isId and "Sentuh Siap • ID/EN" or "Touch Ready • ID/EN"
		else
			footerRightLabel.Text = (isId and "Toggle: [" or "Toggle: [") .. toggleKey.Name .. "]"
		end

		if activeTab then
			pageHeading.Text = resolveText(activeTab.RawName, currentLang)
		end
	end

	onLangChange(function()
		refreshShellLang()
	end)

	idBtn.Activated:Connect(function()
		applyLanguage("id")
	end)
	enBtn.Activated:Connect(function()
		applyLanguage("en")
	end)

	onThemeChange(function(pal)
		local gradSeq = ColorSequence.new({
			ColorSequenceKeypoint.new(0, pal.Accent),
			ColorSequenceKeypoint.new(0.5, pal.AccentSecondary),
			ColorSequenceKeypoint.new(1, BaseTheme.Stroke),
		})
		local brandSeq = ColorSequence.new({
			ColorSequenceKeypoint.new(0, pal.Accent),
			ColorSequenceKeypoint.new(1, pal.AccentSecondary),
		})

		for _, ag in ipairs(subtleGradients) do
			ag.Color = gradSeq
		end
		topDividerGrad.Color = gradSeq
		topGlassGrad.Color = brandSeq

		-- Sync Wordmark Colors with Active Theme!
		local brandHtml = formatBrandRichText(titleText, pal)
		topBrandLabel.Text = brandHtml
		dockBrandLabel.Text = brandHtml

		if dockBadgeGrad then
			dockBadgeGrad.Color = brandSeq
		end
		if logoGrad then
			logoGrad.Color = brandSeq
		end
		logoBoxStroke.Color = pal.Accent
		avatarStroke.Color = pal.Accent
		userSubLabel.TextColor3 = pal.Accent
		langActiveThumb.BackgroundColor3 = pal.Accent
		dockDot.BackgroundColor3 = pal.Accent

		for _, f in ipairs(snowPool) do
			if f.Tinted then
				f.Node.BackgroundColor3 = pal.Glow
			end
		end
	end)

	searchInput.Focused:Connect(function()
		setSearchIconColor(palette.Accent)
		tween(searchStroke, 0.18, { Color = palette.Accent, Thickness = 1.25 })
	end)
	searchInput.FocusLost:Connect(function()
		setSearchIconColor(BaseTheme.Muted)
		tween(searchStroke, 0.18, { Color = BaseTheme.Stroke, Thickness = 1 })
	end)
	searchInput:GetPropertyChangedSignal("Text"):Connect(function()
		local q = string.lower(string.gsub(searchInput.Text, "^%s*(.-)%s*$", "%1"))
		for _, entry in ipairs(searchableItems) do
			if q == "" then
				entry.Frame.Visible = true
			else
				entry.Frame.Visible = string.find(entry.Query, q, 1, true) ~= nil
			end
		end
	end)

	local rotAngle = 20
	local snowClock = 0
	local frameCount = 0
	local lastTick = os.clock()

	table.insert(connections, RunService.RenderStepped:Connect(function(dt: number)
		local stepDt = math.min(dt, 0.05)
		-- Very gentle, calm gradient drift (10 deg/s instead of distracting 40 deg/s)
		rotAngle = (rotAngle + stepDt * 10) % 360
		for _, ag in ipairs(subtleGradients) do
			ag.Rotation = rotAngle
		end

		if snowEnabled and isOpen then
			snowClock += stepDt
			for i = 1, SNOW_COUNT do
				local f = snowPool[i]
				local ny = f.Y + f.Speed * stepDt
				if ny > 1.04 then
					ny = -0.04
					f.BaseX = math.random()
				end
				f.Y = ny
				local nx = f.BaseX + math.sin(snowClock * f.Freq + f.Phase) * f.Amp
				f.Node.Position = UDim2.fromScale(nx, ny)
			end
		end

		frameCount += 1
		local now = os.clock()
		if now - lastTick >= 0.65 then
			local fps = math.clamp(math.floor(frameCount / (now - lastTick) + 0.5), 1, 999)
			frameCount = 0
			lastTick = now

			local pingStr = "--"
			local ok, pingVal = pcall(function()
				return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
			end)
			if ok and typeof(pingVal) == "number" then
				pingStr = tostring(math.floor(pingVal + 0.5))
			end

			statsText.Text = string.format("%d FPS • %s ms", fps, pingStr)
			statsDot.BackgroundColor3 = (fps >= 45) and BaseTheme.Success or BaseTheme.Warning
		end
	end))

	local function setOpen(state: boolean)
		if isOpen == state then
			return
		end
		isOpen = state

		local eff = effectiveScale()
		local dockTargetScale = math.clamp(eff, 0.68, 1.18)

		if isOpen then
			-- Hide Floating Dock smoothly when main window opens
			if floatDock.Visible then
				local hideDock = tween(dockScale, 0.14, { Scale = dockTargetScale * 0.80 }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
				hideDock.Completed:Connect(function()
					if isOpen then
						floatDock.Visible = false
					end
				end)
			end

			windowWrap.Visible = true
			windowScale.Scale = eff * 0.90
			tween(windowScale, 0.24, { Scale = eff }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		else
			-- Minimize main window & pop-in Floating Dock smoothly
			local tw = tween(windowScale, 0.15, { Scale = eff * 0.90 }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
			tw.Completed:Connect(function()
				if not isOpen then
					windowWrap.Visible = false
				end
			end)

			floatDock.Visible = true
			dockScale.Scale = dockTargetScale * 0.80
			tween(dockScale, 0.24, { Scale = dockTargetScale }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		end
	end

	bindDrag(topBar, windowWrap, nil, true, connections)
	bindDrag(floatDock, floatDock, function()
		spawnRipple(floatDock, palette.Accent)
		setOpen(true)
	end, true, connections)

	minBtn.Activated:Connect(function()
		spawnRipple(minBtn, palette.Accent)
		setOpen(false)
	end)

	local windowApi = {}

	function windowApi:SetTheme(themeName: string)
		applyPalette(themeName)
	end

	function windowApi:SetLanguage(langCode: string)
		applyLanguage(langCode)
	end

	function windowApi:GetLanguage(): string
		return currentLang
	end

	function windowApi:OnLanguageChanged(cb: (string) -> ())
		onLangChange(cb)
	end

	function windowApi:SetSnow(enabled: boolean)
		snowEnabled = enabled
		snowLayer.Visible = enabled
	end

	function windowApi:SetScalePercent(percent: number)
		userScaleMult = math.clamp(percent / 100, 0.70, 1.45)
		syncScale()
	end

	function windowApi:SetToggleKey(newKey: Enum.KeyCode)
		toggleKey = newKey
		refreshShellLang()
	end

	local cleanedUp = false
	local function cleanupAll()
		if cleanedUp then
			return
		end
		cleanedUp = true
		for _, conn in ipairs(connections) do
			if conn.Connected then
				conn:Disconnect()
			end
		end
		table.clear(connections)
		if screenGui.Parent then
			screenGui:Destroy()
		end
		if logoEditable then
			pcall(function()
				logoEditable:Destroy()
			end)
			logoEditable = nil
		end
	end

	if typeof(shared) == "table" then
		shared._RaelhubCleanup = cleanupAll
	end
	table.insert(connections, screenGui.Destroying:Connect(cleanupAll))

	function windowApi:Destroy()
		cleanupAll()
	end

	closeBtn.Activated:Connect(function()
		spawnRipple(closeBtn, BaseTheme.Danger)
		task.delay(0.12, function()
			windowApi:Destroy()
		end)
	end)

	table.insert(connections, UserInputService.InputBegan:Connect(function(input: InputObject, gp: boolean)
		if gp or UserInputService:GetFocusedTextBox() then
			return
		end
		if input.KeyCode == toggleKey then
			setOpen(not isOpen)
		end
	end))

	function windowApi:Notify(nTitle: LocalizedText, nBody: LocalizedText, duration: number?)
		local life = duration or 3.2

		local toast = create("Frame", {
			Size = UDim2.fromOffset(280, 66),
			BackgroundColor3 = BaseTheme.BgSurface,
			BackgroundTransparency = 0.04,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			Parent = toastStack,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, 10) }),
			create("UIStroke", { Color = palette.Accent, Transparency = 0.45, Thickness = 1 }),
			create("Frame", {
				Size = UDim2.new(0, 3, 1, 0),
				BackgroundColor3 = palette.Accent,
				BorderSizePixel = 0,
			}),
			create("TextLabel", {
				Position = UDim2.fromOffset(13, 9),
				Size = UDim2.new(1, -22, 0, 16),
				BackgroundTransparency = 1,
				FontFace = FontBold,
				Text = resolveText(nTitle, currentLang),
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = BaseTheme.Text,
			}),
			create("TextLabel", {
				Position = UDim2.fromOffset(13, 27),
				Size = UDim2.new(1, -22, 0, 28),
				BackgroundTransparency = 1,
				FontFace = FontMed,
				Text = resolveText(nBody, currentLang),
				TextSize = 11,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				TextColor3 = BaseTheme.SubText,
			}),
		})

		local timerBar = create("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1),
			Size = UDim2.new(1, 0, 0, 2),
			BackgroundColor3 = palette.Accent,
			BorderSizePixel = 0,
			Parent = toast,
		})

		local sc = create("UIScale", { Scale = 0.88, Parent = toast })
		tween(sc, 0.22, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		tween(timerBar, life, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)

		task.delay(life, function()
			if toast.Parent then
				local out = tween(sc, 0.16, { Scale = 0.86 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
				out.Completed:Connect(function()
					if toast.Parent then
						toast:Destroy()
					end
				end)
			end
		end)
	end

	-- =========================================================
	-- BILINGUAL TAB BUILDER & POLISHED CONTROLS
	-- =========================================================
	function windowApi:CreateTab(tabName: LocalizedText, iconKind: string?)
		local order = #tabs + 1

		local tabBtn = create("TextButton", {
			Name = "Tab_" .. tostring(order),
			LayoutOrder = order,
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundColor3 = palette.AccentSoft,
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ClipsDescendants = true,
			Parent = tabList,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, 9) }),
		})

		local tabStroke = create("UIStroke", {
			Color = palette.Accent,
			Transparency = 1,
			Thickness = 1,
			Parent = tabBtn,
		})

		local activeBar = create("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 5, 0.5, 0),
			Size = UDim2.fromOffset(3, 6),
			BackgroundColor3 = palette.Accent,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = tabBtn,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})

		local _, setTabIconColor = buildVectorIcon(iconKind or "diamond", tabBtn, BaseTheme.Muted)

		local tabLabel = create("TextLabel", {
			Position = UDim2.fromOffset(37, 0),
			Size = UDim2.new(1, -44, 1, 0),
			BackgroundTransparency = 1,
			FontFace = FontSemi,
			Text = resolveText(tabName, currentLang),
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = BaseTheme.SubText,
			Parent = tabBtn,
		})

		local page = create("ScrollingFrame", {
			Name = "Page_" .. tostring(order),
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = BaseTheme.StrokeBright,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Visible = false,
			Parent = pagesContainer,
		}, {
			create("UIPadding", {
				PaddingTop = UDim.new(0, 4),
				PaddingBottom = UDim.new(0, 16),
				PaddingLeft = UDim.new(0, 18),
				PaddingRight = UDim.new(0, 18),
			}),
			create("UIListLayout", {
				Padding = UDim.new(0, 8),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})

		local tabEntry = {
			RawName = tabName,
			Button = tabBtn,
			Stroke = tabStroke,
			Bar = activeBar,
			SetIconColor = setTabIconColor,
			Label = tabLabel,
			Page = page,
		}

		tabBtn.MouseEnter:Connect(function()
			if activeTab ~= tabEntry then
				tween(tabBtn, 0.14, { BackgroundColor3 = BaseTheme.Card, BackgroundTransparency = 0.45 })
				tween(tabLabel, 0.14, { TextColor3 = BaseTheme.Text })
			end
		end)
		tabBtn.MouseLeave:Connect(function()
			if activeTab ~= tabEntry then
				tween(tabBtn, 0.16, { BackgroundTransparency = 1 })
				tween(tabLabel, 0.16, { TextColor3 = BaseTheme.SubText })
			end
		end)

		onLangChange(function(lang)
			tabLabel.Text = resolveText(tabName, lang)
			if activeTab == tabEntry then
				pageHeading.Text = resolveText(tabName, lang)
			end
		end)

		local function activateTab()
			local changed = (activeTab ~= tabEntry)
			activeTab = tabEntry
			pageHeading.Text = resolveText(tabName, currentLang)
			for _, t in ipairs(tabs) do
				local sel = (t == tabEntry)
				t.Page.Visible = sel
				t.SetIconColor(sel and palette.Accent or BaseTheme.Muted)
				tween(t.Button, 0.2, {
					BackgroundTransparency = sel and 0.18 or 1,
					BackgroundColor3 = palette.AccentSoft,
				})
				tween(t.Stroke, 0.2, {
					Transparency = sel and 0.55 or 1,
					Color = palette.Accent,
				})
				tween(t.Bar, 0.22, {
					BackgroundTransparency = sel and 0 or 1,
					BackgroundColor3 = palette.Accent,
					Size = sel and UDim2.fromOffset(3, 18) or UDim2.fromOffset(3, 6),
				})
				tween(t.Label, 0.2, {
					TextColor3 = sel and BaseTheme.Text or BaseTheme.SubText,
				})
			end

			-- Smooth subtle slide-in when switching tab
			if changed then
				page.Position = UDim2.fromOffset(0, 10)
				tween(page, 0.22, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
			end
		end

		tabBtn.Activated:Connect(function()
			spawnRipple(tabBtn, palette.Accent)
			activateTab()
		end)

		onThemeChange(function(pal)
			if activeTab == tabEntry then
				tabBtn.BackgroundColor3 = pal.AccentSoft
				tabStroke.Color = pal.Accent
				activeBar.BackgroundColor3 = pal.Accent
				setTabIconColor(pal.Accent)
			end
		end)

		local itemOrder = 0
		local function nextOrder(): number
			itemOrder += 1
			return itemOrder
		end

		local function registerSearch(frame: GuiObject, title: LocalizedText, desc: LocalizedText?)
			table.insert(searchableItems, {
				Frame = frame,
				Query = string.lower(flattenQuery(title) .. " " .. flattenQuery(desc)),
			})
		end

		function tabEntry:AddSection(secTitle: LocalizedText)
			local wrap = create("Frame", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 22),
				BackgroundTransparency = 1,
				Parent = page,
			})

			local lbl = create("TextLabel", {
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 22),
				BackgroundTransparency = 1,
				FontFace = FontBold,
				Text = string.upper(resolveText(secTitle, currentLang)),
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = BaseTheme.Muted,
				Parent = wrap,
			})

			onLangChange(function(lang)
				lbl.Text = string.upper(resolveText(secTitle, lang))
			end)

			return lbl
		end

		function tabEntry:AddBanner(headline: LocalizedText, subline: LocalizedText)
			local card = create("Frame", {
				LayoutOrder = nextOrder(),
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1, 0, 0, 0),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				Parent = page,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 10) }),
				create("UIPadding", {
					PaddingTop = UDim.new(0, 12),
					PaddingBottom = UDim.new(0, 12),
					PaddingLeft = UDim.new(0, 14),
					PaddingRight = UDim.new(0, 14),
				}),
				create("UIListLayout", {
					Padding = UDim.new(0, 4),
					SortOrder = Enum.SortOrder.LayoutOrder,
				}),
			})

			local bGrad = create("UIGradient", { Rotation = 18, Parent = card })
			local bStroke = create("UIStroke", { Thickness = 1, Transparency = 0.45, Parent = card })

			local headLbl = create("TextLabel", {
				LayoutOrder = 1,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1, 0, 0, 0),
				BackgroundTransparency = 1,
				FontFace = FontHeavy,
				Text = resolveText(headline, currentLang),
				TextSize = 14,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = BaseTheme.Text,
				Parent = card,
			})

			local subLbl = create("TextLabel", {
				LayoutOrder = 2,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1, 0, 0, 0),
				BackgroundTransparency = 1,
				FontFace = FontMed,
				Text = resolveText(subline, currentLang),
				TextSize = 11,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = BaseTheme.SubText,
				Parent = card,
			})

			onLangChange(function(lang)
				headLbl.Text = resolveText(headline, lang)
				subLbl.Text = resolveText(subline, lang)
			end)

			onThemeChange(function(pal)
				bGrad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, pal.AccentSoft),
					ColorSequenceKeypoint.new(1, BaseTheme.Card),
				})
				bStroke.Color = pal.Accent
			end)

			registerSearch(card, headline, subline)
			return card
		end

		function tabEntry:AddToggle(label: LocalizedText, desc: LocalizedText?, defaultState: boolean?, callback: ((boolean) -> ())?)
			local state = defaultState == true
			local hasDesc = (desc ~= nil and resolveText(desc, currentLang) ~= "")
			local height = hasDesc and 58 or 46

			local function normalCardBg(): Color3
				return state and BaseTheme.Card:Lerp(palette.AccentSoft, 0.35) or BaseTheme.Card
			end

			local row = create("TextButton", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, height),
				BackgroundColor3 = normalCardBg(),
				Text = "",
				AutoButtonColor = false,
				ClipsDescendants = true,
				Parent = page,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 10) }),
			})

			local rowStroke = create("UIStroke", {
				Color = state and palette.Accent or BaseTheme.Stroke,
				Transparency = state and 0.48 or 0.15,
				Thickness = 1,
				Parent = row,
			})

			bindCardHover(
				row,
				rowStroke,
				normalCardBg,
				function() return state and BaseTheme.CardHover:Lerp(palette.AccentSoft, 0.35) or BaseTheme.CardHover end,
				function() return state and palette.Accent or BaseTheme.Stroke, state and 0.48 or 0.15 end,
				function() return state and palette.Accent or BaseTheme.StrokeBright, state and 0.25 or 0 end
			)

			local titleLbl = create("TextLabel", {
				Position = UDim2.fromOffset(14, hasDesc and 9 or 0),
				Size = UDim2.new(1, -96, 0, hasDesc and 19 or height),
				BackgroundTransparency = 1,
				FontFace = FontSemi,
				Text = resolveText(label, currentLang),
				TextSize = 13,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = BaseTheme.Text,
				Parent = row,
			})

			local descLbl: TextLabel? = nil
			if hasDesc then
				descLbl = create("TextLabel", {
					Position = UDim2.fromOffset(14, 30),
					Size = UDim2.new(1, -96, 0, 17),
					BackgroundTransparency = 1,
					FontFace = FontMed,
					Text = resolveText(desc, currentLang),
					TextSize = 11,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = BaseTheme.Muted,
					Parent = row,
				})
			end

			onLangChange(function(lang)
				titleLbl.Text = resolveText(label, lang)
				if descLbl then
					descLbl.Text = resolveText(desc, lang)
				end
			end)

			local track = create("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				Size = UDim2.fromOffset(44, 24),
				BackgroundColor3 = state and Color3.new(1, 1, 1) or BaseTheme.BgDark,
				BorderSizePixel = 0,
				Parent = row,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
				create("UIStroke", { Color = BaseTheme.StrokeBright, Transparency = 0.45, Thickness = 1 }),
			})

			local trackGrad = create("UIGradient", {
				Rotation = 0,
				Enabled = state,
				Parent = track,
			})

			local knob = create("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = state and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
				Size = UDim2.fromOffset(18, 18),
				BackgroundColor3 = BaseTheme.Text,
				BorderSizePixel = 0,
				Parent = track,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})

			local function syncVisual()
				trackGrad.Enabled = state
				tween(row, 0.2, { BackgroundColor3 = normalCardBg() })
				tween(track, 0.2, { BackgroundColor3 = state and Color3.new(1, 1, 1) or BaseTheme.BgDark })
				tween(rowStroke, 0.2, {
					Color = state and palette.Accent or BaseTheme.Stroke,
					Transparency = state and 0.48 or 0.15,
				})
				tween(
					knob,
					0.24,
					{ Position = state and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) },
					Enum.EasingStyle.Back,
					Enum.EasingDirection.Out
				)
			end

			onThemeChange(function(pal)
				trackGrad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, pal.Accent),
					ColorSequenceKeypoint.new(1, pal.AccentSecondary),
				})
				if state then
					rowStroke.Color = pal.Accent
					row.BackgroundColor3 = normalCardBg()
				end
			end)

			row.Activated:Connect(function()
				state = not state
				spawnRipple(row, palette.Accent)
				syncVisual()
				if callback then
					task.spawn(callback, state)
				end
			end)

			registerSearch(row, label, desc)

			return {
				Set = function(_, v: boolean)
					state = v
					syncVisual()
					if callback then
						task.spawn(callback, state)
					end
				end,
				Get = function()
					return state
				end,
			}
		end

		function tabEntry:AddButton(label: LocalizedText, desc: LocalizedText?, actionTag: LocalizedText?, callback: (() -> ())?)
			local hasDesc = (desc ~= nil and resolveText(desc, currentLang) ~= "")
			local height = hasDesc and 58 or 46

			local row = create("TextButton", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, height),
				BackgroundColor3 = BaseTheme.Card,
				Text = "",
				AutoButtonColor = false,
				ClipsDescendants = true,
				Parent = page,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 10) }),
			})
			local rowStroke = create("UIStroke", { Color = BaseTheme.Stroke, Transparency = 0.15, Thickness = 1, Parent = row })

			local titleLbl = create("TextLabel", {
				Position = UDim2.fromOffset(14, hasDesc and 9 or 0),
				Size = UDim2.new(1, -112, 0, hasDesc and 19 or height),
				BackgroundTransparency = 1,
				FontFace = FontSemi,
				Text = resolveText(label, currentLang),
				TextSize = 13,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = BaseTheme.Text,
				Parent = row,
			})

			local descLbl: TextLabel? = nil
			if hasDesc then
				descLbl = create("TextLabel", {
					Position = UDim2.fromOffset(14, 30),
					Size = UDim2.new(1, -112, 0, 17),
					BackgroundTransparency = 1,
					FontFace = FontMed,
					Text = resolveText(desc, currentLang),
					TextSize = 11,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = BaseTheme.Muted,
					Parent = row,
				})
			end

			-- Sleeker soft-accent pill button
			local pill = create("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				Size = UDim2.fromOffset(84, 26),
				BackgroundColor3 = palette.AccentSoft,
				BorderSizePixel = 0,
				Parent = row,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 7) }),
			})
			local pillStroke = create("UIStroke", {
				Color = palette.Accent,
				Transparency = 0.40,
				Thickness = 1,
				Parent = pill,
			})
			local pillLbl = create("TextLabel", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				FontFace = FontBold,
				Text = actionTag and resolveText(actionTag, currentLang) or (currentLang == "id" and "Jalankan" or "Execute"),
				TextSize = 11,
				TextColor3 = palette.Accent,
				Parent = pill,
			})

			row.MouseEnter:Connect(function()
				tween(row, 0.16, { BackgroundColor3 = BaseTheme.CardHover })
				tween(rowStroke, 0.16, { Color = BaseTheme.StrokeBright, Transparency = 0 })
				tween(pill, 0.16, { BackgroundColor3 = palette.Accent })
				tween(pillLbl, 0.16, { TextColor3 = BaseTheme.BgDark })
			end)
			row.MouseLeave:Connect(function()
				tween(row, 0.18, { BackgroundColor3 = BaseTheme.Card })
				tween(rowStroke, 0.18, { Color = BaseTheme.Stroke, Transparency = 0.15 })
				tween(pill, 0.18, { BackgroundColor3 = palette.AccentSoft })
				tween(pillLbl, 0.18, { TextColor3 = palette.Accent })
			end)

			onLangChange(function(lang)
				titleLbl.Text = resolveText(label, lang)
				if descLbl then
					descLbl.Text = resolveText(desc, lang)
				end
				pillLbl.Text = actionTag and resolveText(actionTag, lang) or (lang == "id" and "Jalankan" or "Execute")
			end)

			onThemeChange(function(pal)
				pill.BackgroundColor3 = pal.AccentSoft
				pillStroke.Color = pal.Accent
				pillLbl.TextColor3 = pal.Accent
			end)

			row.Activated:Connect(function()
				spawnRipple(row, palette.Accent)
				if callback then
					task.spawn(callback)
				end
			end)

			registerSearch(row, label, desc)
			return row
		end

		function tabEntry:AddCycle(label: LocalizedText, options: { LocalizedText }, defaultIdx: number?, callback: ((string, number) -> ())?)
			local list: { LocalizedText } = (#options > 0) and options or { "-" }
			local idx = math.clamp(defaultIdx or 1, 1, #list)

			local card = create("Frame", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 48),
				BackgroundColor3 = BaseTheme.Card,
				Parent = page,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 10) }),
			})
			local cardStroke = create("UIStroke", { Color = BaseTheme.Stroke, Transparency = 0.15, Thickness = 1, Parent = card })
			bindCardHover(
				card,
				cardStroke,
				function() return BaseTheme.Card end,
				function() return BaseTheme.CardHover end,
				function() return BaseTheme.Stroke, 0.15 end,
				function() return BaseTheme.StrokeBright, 0 end
			)

			local titleLbl = create("TextLabel", {
				Position = UDim2.fromOffset(14, 0),
				Size = UDim2.new(1, -206, 1, 0),
				BackgroundTransparency = 1,
				FontFace = FontSemi,
				Text = resolveText(label, currentLang),
				TextSize = 13,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = BaseTheme.Text,
				Parent = card,
			})

			local stepper = create("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				Size = UDim2.fromOffset(178, 30),
				BackgroundColor3 = BaseTheme.BgDark,
				Parent = card,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				create("UIStroke", { Color = BaseTheme.Stroke, Transparency = 0.2, Thickness = 1 }),
			})

			local prevBtn = create("TextButton", {
				Size = UDim2.fromOffset(28, 30),
				BackgroundTransparency = 1,
				FontFace = FontHeavy,
				Text = "‹",
				TextSize = 16,
				TextColor3 = BaseTheme.SubText,
				Parent = stepper,
			})

			local valText = create("TextLabel", {
				Position = UDim2.fromOffset(28, 0),
				Size = UDim2.new(1, -56, 1, 0),
				BackgroundTransparency = 1,
				FontFace = FontBold,
				Text = resolveText(list[idx], currentLang),
				TextSize = 11,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextColor3 = palette.Accent,
				Parent = stepper,
			})

			local nextBtn = create("TextButton", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.fromScale(1, 0),
				Size = UDim2.fromOffset(28, 30),
				BackgroundTransparency = 1,
				FontFace = FontHeavy,
				Text = "›",
				TextSize = 16,
				TextColor3 = BaseTheme.SubText,
				Parent = stepper,
			})

			for _, arrowBtn in ipairs({ prevBtn, nextBtn }) do
				arrowBtn.MouseEnter:Connect(function()
					tween(arrowBtn, 0.12, { TextColor3 = BaseTheme.Text })
				end)
				arrowBtn.MouseLeave:Connect(function()
					tween(arrowBtn, 0.14, { TextColor3 = BaseTheme.SubText })
				end)
			end

			onLangChange(function(lang)
				titleLbl.Text = resolveText(label, lang)
				valText.Text = resolveText(list[idx], lang)
			end)

			onThemeChange(function(pal)
				valText.TextColor3 = pal.Accent
			end)

			local function stepBy(delta: number, fireCb: boolean)
				idx = ((idx - 1 + delta) % #list) + 1
				valText.Text = resolveText(list[idx], currentLang)
				if fireCb and callback then
					task.spawn(callback, resolveText(list[idx], currentLang), idx)
				end
			end

			prevBtn.Activated:Connect(function()
				stepBy(-1, true)
			end)
			nextBtn.Activated:Connect(function()
				stepBy(1, true)
			end)

			local optBlob = {}
			for _, o in ipairs(list) do
				table.insert(optBlob, flattenQuery(o))
			end
			registerSearch(card, label, table.concat(optBlob, " "))

			return {
				SetIndex = function(_, newIdx: number, fireCb: boolean?)
					idx = math.clamp(newIdx, 1, #list)
					valText.Text = resolveText(list[idx], currentLang)
					if fireCb and callback then
						task.spawn(callback, resolveText(list[idx], currentLang), idx)
					end
				end,
				Get = function()
					return resolveText(list[idx], currentLang), idx
				end,
			}
		end

		function tabEntry:AddSlider(label: LocalizedText, minVal: number, maxVal: number, defaultVal: number?, stepSize: number?, callback: ((number) -> ())?)
			local stepUnit = stepSize or 1
			local value = math.clamp(defaultVal or minVal, minVal, maxVal)
			local dragging = false
			local activeSlideInput: InputObject? = nil

			local card = create("Frame", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 62),
				BackgroundColor3 = BaseTheme.Card,
				Parent = page,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 10) }),
			})
			local cardStroke = create("UIStroke", { Color = BaseTheme.Stroke, Transparency = 0.15, Thickness = 1, Parent = card })
			bindCardHover(
				card,
				cardStroke,
				function() return BaseTheme.Card end,
				function() return BaseTheme.CardHover end,
				function() return BaseTheme.Stroke, 0.15 end,
				function() return BaseTheme.StrokeBright, 0 end
			)

			local titleLbl = create("TextLabel", {
				Position = UDim2.fromOffset(14, 9),
				Size = UDim2.new(1, -142, 0, 19),
				BackgroundTransparency = 1,
				FontFace = FontSemi,
				Text = resolveText(label, currentLang),
				TextSize = 13,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = BaseTheme.Text,
				Parent = card,
			})

			onLangChange(function(lang)
				titleLbl.Text = resolveText(label, lang)
			end)

			local minusBtn = create("TextButton", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -94, 0, 8),
				Size = UDim2.fromOffset(22, 20),
				BackgroundColor3 = BaseTheme.BgDark,
				FontFace = FontBold,
				Text = "−",
				TextSize = 13,
				TextColor3 = BaseTheme.SubText,
				AutoButtonColor = false,
				Parent = card,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 6) }),
				create("UIStroke", { Color = BaseTheme.Stroke, Thickness = 1 }),
			})

			local valBadge = create("TextLabel", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -40, 0, 8),
				Size = UDim2.fromOffset(50, 20),
				BackgroundColor3 = BaseTheme.BgDark,
				FontFace = FontBold,
				Text = tostring(value),
				TextSize = 11,
				TextColor3 = palette.Accent,
				Parent = card,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 6) }),
			})

			local plusBtn = create("TextButton", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -14, 0, 8),
				Size = UDim2.fromOffset(22, 20),
				BackgroundColor3 = BaseTheme.BgDark,
				FontFace = FontBold,
				Text = "+",
				TextSize = 13,
				TextColor3 = BaseTheme.SubText,
				AutoButtonColor = false,
				Parent = card,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 6) }),
				create("UIStroke", { Color = BaseTheme.Stroke, Thickness = 1 }),
			})

			local railHitbox = create("Frame", {
				Position = UDim2.fromOffset(14, 34),
				Size = UDim2.new(1, -28, 0, 20),
				BackgroundTransparency = 1,
				Parent = card,
			})

			local rail = create("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.fromScale(0, 0.5),
				Size = UDim2.new(1, 0, 0, 6),
				BackgroundColor3 = BaseTheme.BgDark,
				BorderSizePixel = 0,
				Parent = railHitbox,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})

			local initRatio = (value - minVal) / math.max(maxVal - minVal, 1)
			local fill = create("Frame", {
				Size = UDim2.new(initRatio, 0, 1, 0),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				Parent = rail,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})
			local fillGrad = create("UIGradient", { Rotation = 0, Parent = fill })

			local thumb = create("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(initRatio, 0, 0.5, 0),
				Size = UDim2.fromOffset(14, 14),
				BackgroundColor3 = BaseTheme.Text,
				BorderSizePixel = 0,
				Parent = rail,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})
			local thumbStroke = create("UIStroke", {
				Color = palette.Accent,
				Thickness = 2.2,
				Parent = thumb,
			})

			onThemeChange(function(pal)
				valBadge.TextColor3 = pal.Accent
				thumbStroke.Color = pal.Accent
				fillGrad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, pal.Accent),
					ColorSequenceKeypoint.new(1, pal.AccentSecondary),
				})
			end)

			local function setValue(raw: number)
				local snapped = math.clamp(math.floor((raw - minVal) / stepUnit + 0.5) * stepUnit + minVal, minVal, maxVal)
				if snapped ~= value then
					value = snapped
					valBadge.Text = tostring(value)
					local ratio = (value - minVal) / math.max(maxVal - minVal, 1)
					tween(fill, 0.08, { Size = UDim2.new(ratio, 0, 1, 0) })
					tween(thumb, 0.08, { Position = UDim2.new(ratio, 0, 0.5, 0) })
					if callback then
						task.spawn(callback, value)
					end
				end
			end

			local function updateFromX(screenX: number)
				local ratio = math.clamp((screenX - rail.AbsolutePosition.X) / math.max(rail.AbsoluteSize.X, 1), 0, 1)
				setValue(minVal + (maxVal - minVal) * ratio)
			end

			minusBtn.Activated:Connect(function()
				setValue(value - stepUnit)
			end)
			plusBtn.Activated:Connect(function()
				setValue(value + stepUnit)
			end)

			railHitbox.InputBegan:Connect(function(input: InputObject)
				if isPointer(input) and not dragging then
					dragging = true
					activeSlideInput = input
					tween(thumb, 0.14, { Size = UDim2.fromOffset(18, 18) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
					updateFromX(input.Position.X)
				end
			end)

			table.insert(connections, UserInputService.InputChanged:Connect(function(input: InputObject)
				if not dragging or not activeSlideInput then
					return
				end
				local sameTouch = (activeSlideInput.UserInputType == Enum.UserInputType.Touch and input == activeSlideInput)
				local mouseMove = (activeSlideInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement)
				if sameTouch or mouseMove then
					updateFromX(input.Position.X)
				end
			end))

			table.insert(connections, UserInputService.InputEnded:Connect(function(input: InputObject)
				if dragging and input == activeSlideInput then
					dragging = false
					activeSlideInput = nil
					tween(thumb, 0.14, { Size = UDim2.fromOffset(14, 14) })
				end
			end))

			registerSearch(card, label, nil)

			return {
				Set = function(_, v: number)
					setValue(v)
				end,
				Get = function()
					return value
				end,
			}
		end

		function tabEntry:AddDropdown(label: LocalizedText, options: { LocalizedText }, defaultIdx: number?, callback: ((string, number) -> ())?)
			local list: { LocalizedText } = (#options > 0) and options or { "-" }
			local selectedIdx = math.clamp(defaultIdx or 1, 1, #list)
			local expanded = false
			local HEADER_H = 48
			local ITEM_H = 32
			local MAX_VISIBLE = 5

			local card = create("Frame", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, HEADER_H),
				BackgroundColor3 = BaseTheme.Card,
				ClipsDescendants = true,
				Parent = page,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 10) }),
			})
			local cardStroke = create("UIStroke", { Color = BaseTheme.Stroke, Transparency = 0.15, Thickness = 1, Parent = card })

			local headerBtn = create("TextButton", {
				Size = UDim2.new(1, 0, 0, HEADER_H),
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				Parent = card,
			})

			bindCardHover(
				card,
				cardStroke,
				function() return BaseTheme.Card end,
				function() return BaseTheme.CardHover end,
				function() return expanded and palette.Accent or BaseTheme.Stroke, expanded and 0.45 or 0.15 end,
				function() return expanded and palette.Accent or BaseTheme.StrokeBright, expanded and 0.25 or 0 end
			)

			local titleLbl = create("TextLabel", {
				Position = UDim2.fromOffset(14, 0),
				Size = UDim2.new(1, -184, 1, 0),
				BackgroundTransparency = 1,
				FontFace = FontSemi,
				Text = resolveText(label, currentLang),
				TextSize = 13,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = BaseTheme.Text,
				Parent = headerBtn,
			})

			local selPill = create("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				Size = UDim2.fromOffset(156, 28),
				BackgroundColor3 = BaseTheme.BgDark,
				Parent = headerBtn,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
				create("UIStroke", { Color = BaseTheme.Stroke, Transparency = 0.2, Thickness = 1 }),
			})

			local selValLbl = create("TextLabel", {
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(1, -30, 1, 0),
				BackgroundTransparency = 1,
				FontFace = FontBold,
				Text = resolveText(list[selectedIdx], currentLang),
				TextSize = 11,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = palette.Accent,
				Parent = selPill,
			})

			-- Crisp vector chevron (100% font-independent, never renders as a missing-glyph box)
			local chevron = create("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -9, 0.5, 0),
				Size = UDim2.fromOffset(12, 12),
				BackgroundTransparency = 1,
				Parent = selPill,
			})
			local chevLeft = create("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(4, 6),
				Size = UDim2.fromOffset(6, 1.8),
				Rotation = 45,
				BackgroundColor3 = BaseTheme.SubText,
				BorderSizePixel = 0,
				Parent = chevron,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})
			local chevRight = create("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(8, 6),
				Size = UDim2.fromOffset(6, 1.8),
				Rotation = -45,
				BackgroundColor3 = BaseTheme.SubText,
				BorderSizePixel = 0,
				Parent = chevron,
			}, {
				create("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})

			local visibleRows = math.min(#list, MAX_VISIBLE)
			local listHeight = visibleRows * (ITEM_H + 4) + 8

			local optScroll = create("ScrollingFrame", {
				Position = UDim2.fromOffset(10, HEADER_H),
				Size = UDim2.new(1, -20, 0, listHeight),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 2,
				ScrollBarImageColor3 = BaseTheme.StrokeBright,
				CanvasSize = UDim2.new(),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				Parent = card,
			}, {
				create("UIPadding", {
					PaddingTop = UDim.new(0, 2),
					PaddingBottom = UDim.new(0, 6),
				}),
				create("UIListLayout", {
					Padding = UDim.new(0, 4),
					SortOrder = Enum.SortOrder.LayoutOrder,
				}),
			})

			local optRows: { { Btn: TextButton, Lbl: TextLabel, Raw: LocalizedText, Idx: number } } = {}

			local function refreshOptions()
				selValLbl.Text = resolveText(list[selectedIdx], currentLang)
				for _, r in ipairs(optRows) do
					local isSel = (r.Idx == selectedIdx)
					r.Lbl.Text = resolveText(r.Raw, currentLang)
					tween(r.Btn, 0.14, {
						BackgroundColor3 = isSel and palette.AccentSoft or BaseTheme.BgDark,
					})
					tween(r.Lbl, 0.14, {
						TextColor3 = isSel and palette.Accent or BaseTheme.SubText,
					})
				end
			end

			local function setExpanded(openState: boolean)
				expanded = openState
				local targetH = expanded and (HEADER_H + listHeight + 4) or HEADER_H
				tween(card, 0.22, { Size = UDim2.new(1, 0, 0, targetH) })
				tween(chevron, 0.2, { Rotation = expanded and 180 or 0 })
				local chevCol = expanded and palette.Accent or BaseTheme.SubText
				tween(chevLeft, 0.2, { BackgroundColor3 = chevCol })
				tween(chevRight, 0.2, { BackgroundColor3 = chevCol })
				tween(cardStroke, 0.2, {
					Color = expanded and palette.Accent or BaseTheme.Stroke,
					Transparency = expanded and 0.45 or 0.15,
				})
			end

			for i, opt in ipairs(list) do
				local oBtn = create("TextButton", {
					LayoutOrder = i,
					Size = UDim2.new(1, 0, 0, ITEM_H),
					BackgroundColor3 = (i == selectedIdx) and palette.AccentSoft or BaseTheme.BgDark,
					Text = "",
					AutoButtonColor = false,
					Parent = optScroll,
				}, {
					create("UICorner", { CornerRadius = UDim.new(0, 7) }),
				})

				local oLbl = create("TextLabel", {
					Position = UDim2.fromOffset(10, 0),
					Size = UDim2.new(1, -20, 1, 0),
					BackgroundTransparency = 1,
					FontFace = FontSemi,
					Text = resolveText(opt, currentLang),
					TextSize = 11,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = (i == selectedIdx) and palette.Accent or BaseTheme.SubText,
					Parent = oBtn,
				})

				oBtn.Activated:Connect(function()
					selectedIdx = i
					refreshOptions()
					setExpanded(false)
					if callback then
						task.spawn(callback, resolveText(list[selectedIdx], currentLang), selectedIdx)
					end
				end)

				table.insert(optRows, { Btn = oBtn, Lbl = oLbl, Raw = opt, Idx = i })
			end

			headerBtn.Activated:Connect(function()
				setExpanded(not expanded)
			end)

			onLangChange(function(lang)
				titleLbl.Text = resolveText(label, lang)
				refreshOptions()
			end)

			onThemeChange(function(pal)
				selValLbl.TextColor3 = pal.Accent
				if expanded then
					cardStroke.Color = pal.Accent
				end
				refreshOptions()
			end)

			local optBlob = {}
			for _, o in ipairs(list) do
				table.insert(optBlob, flattenQuery(o))
			end
			registerSearch(card, label, table.concat(optBlob, " "))

			return {
				SetIndex = function(_, newIdx: number, fireCb: boolean?)
					selectedIdx = math.clamp(newIdx, 1, #list)
					refreshOptions()
					if fireCb and callback then
						task.spawn(callback, resolveText(list[selectedIdx], currentLang), selectedIdx)
					end
				end,
				Get = function()
					return resolveText(list[selectedIdx], currentLang), selectedIdx
				end,
			}
		end

		function tabEntry:AddInput(label: LocalizedText, placeholder: LocalizedText?, defaultText: string?, callback: ((string) -> ())?)
			local card = create("Frame", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 50),
				BackgroundColor3 = BaseTheme.Card,
				Parent = page,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 10) }),
			})
			local cardStroke = create("UIStroke", { Color = BaseTheme.Stroke, Transparency = 0.15, Thickness = 1, Parent = card })

			local titleLbl = create("TextLabel", {
				Position = UDim2.fromOffset(14, 0),
				Size = UDim2.new(1, -196, 1, 0),
				BackgroundTransparency = 1,
				FontFace = FontSemi,
				Text = resolveText(label, currentLang),
				TextSize = 13,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = BaseTheme.Text,
				Parent = card,
			})

			local boxWrap = create("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				Size = UDim2.fromOffset(168, 30),
				BackgroundColor3 = BaseTheme.BgDark,
				Parent = card,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
			})
			local boxStroke = create("UIStroke", { Color = BaseTheme.Stroke, Transparency = 0.15, Thickness = 1, Parent = boxWrap })

			local inputBox = create("TextBox", {
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(1, -20, 1, 0),
				BackgroundTransparency = 1,
				FontFace = FontMed,
				Text = defaultText or "",
				PlaceholderText = resolveText(placeholder or { id = "Ketik di sini...", en = "Type here..." }, currentLang),
				PlaceholderColor3 = BaseTheme.Muted,
				TextSize = 11,
				TextColor3 = BaseTheme.Text,
				TextXAlignment = Enum.TextXAlignment.Left,
				ClearTextOnFocus = false,
				Parent = boxWrap,
			})

			inputBox.Focused:Connect(function()
				tween(boxStroke, 0.16, { Color = palette.Accent, Transparency = 0 })
			end)
			inputBox.FocusLost:Connect(function()
				tween(boxStroke, 0.18, { Color = BaseTheme.Stroke, Transparency = 0.15 })
				if callback then
					task.spawn(callback, inputBox.Text)
				end
			end)

			onLangChange(function(lang)
				titleLbl.Text = resolveText(label, lang)
				inputBox.PlaceholderText = resolveText(placeholder or { id = "Ketik di sini...", en = "Type here..." }, lang)
			end)

			registerSearch(card, label, placeholder)

			return {
				Set = function(_, txt: string)
					inputBox.Text = txt
				end,
				Get = function()
					return inputBox.Text
				end,
			}
		end

		function tabEntry:AddKeybind(label: LocalizedText, defaultKey: Enum.KeyCode?, callback: ((Enum.KeyCode) -> ())?)
			local boundKey: Enum.KeyCode = defaultKey or Enum.KeyCode.RightControl
			local listening = false

			local card = create("Frame", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 48),
				BackgroundColor3 = BaseTheme.Card,
				Parent = page,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 10) }),
			})
			local cardStroke = create("UIStroke", { Color = BaseTheme.Stroke, Transparency = 0.15, Thickness = 1, Parent = card })
			bindCardHover(
				card,
				cardStroke,
				function() return BaseTheme.Card end,
				function() return BaseTheme.CardHover end,
				function() return BaseTheme.Stroke, 0.15 end,
				function() return BaseTheme.StrokeBright, 0 end
			)

			local titleLbl = create("TextLabel", {
				Position = UDim2.fromOffset(14, 0),
				Size = UDim2.new(1, -138, 1, 0),
				BackgroundTransparency = 1,
				FontFace = FontSemi,
				Text = resolveText(label, currentLang),
				TextSize = 13,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = BaseTheme.Text,
				Parent = card,
			})

			local keyBtn = create("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				Size = UDim2.fromOffset(110, 28),
				BackgroundColor3 = BaseTheme.BgDark,
				FontFace = FontBold,
				Text = isMobileOnly and (currentLang == "id" and "Sentuh" or "Touch") or boundKey.Name,
				TextSize = 11,
				TextColor3 = palette.Accent,
				AutoButtonColor = false,
				Parent = card,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, 8) }),
			})
			local keyStroke = create("UIStroke", { Color = BaseTheme.Stroke, Transparency = 0.15, Thickness = 1, Parent = keyBtn })

			onLangChange(function(lang)
				titleLbl.Text = resolveText(label, lang)
				if isMobileOnly then
					keyBtn.Text = (lang == "id") and "Sentuh" or "Touch"
				elseif listening then
					keyBtn.Text = (lang == "id") and "Tekan tombol..." or "Press key..."
				end
			end)

			onThemeChange(function(pal)
				keyBtn.TextColor3 = pal.Accent
				if listening then
					keyStroke.Color = pal.Accent
				end
			end)

			keyBtn.Activated:Connect(function()
				if isMobileOnly then
					return
				end
				listening = true
				keyBtn.Text = (currentLang == "id") and "Tekan tombol..." or "Press key..."
				tween(keyStroke, 0.15, { Color = palette.Accent, Transparency = 0 })
			end)

			table.insert(connections, UserInputService.InputBegan:Connect(function(input: InputObject, gp: boolean)
				if not listening or gp then
					return
				end
				if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown then
					listening = false
					boundKey = input.KeyCode
					keyBtn.Text = boundKey.Name
					tween(keyStroke, 0.15, { Color = BaseTheme.Stroke, Transparency = 0.15 })
					if callback then
						task.spawn(callback, boundKey)
					end
				end
			end))

			registerSearch(card, label, nil)

			return {
				Set = function(_, k: Enum.KeyCode)
					boundKey = k
					if not isMobileOnly then
						keyBtn.Text = boundKey.Name
					end
				end,
				Get = function()
					return boundKey
				end,
			}
		end

		table.insert(tabs, tabEntry)
		if #tabs == 1 or not activeTab then
			activateTab()
		end

		return tabEntry
	end

	function windowApi:CopyDiscord()
		local copied = copyToClipboard(discordUrl)
		if copied then
			windowApi:Notify(
				{ id = "Discord Raelhub Disalin!", en = "Raelhub Discord Copied!" },
				{
					id = discordUrl .. " disalin — tempel di Discord atau browser kamu.",
					en = discordUrl .. " copied — paste in Discord or your browser.",
				},
				3.4
			)
		else
			windowApi:Notify(
				"Discord Raelhub",
				{
					id = "Invite: " .. discordUrl,
					en = "Invite: " .. discordUrl,
				},
				4
			)
		end
	end

	discordSideBtn.Activated:Connect(function()
		spawnRipple(discordSideBtn, DISCORD_BLURPLE)
		windowApi:CopyDiscord()
	end)

	return windowApi
end

-- =========================================================
-- DEFAULT BILINGUAL SHOWCASE INSTANCE (ID + EN)
-- =========================================================
local Window = Raelhub.CreateWindow({
	Title = "Raelhub",
	Author = "Made by Realx13",
	Version = "v2.7",
	Theme = "Obsidian Mono",
	Language = "id",
	DiscordUrl = "https://discord.gg/m6fvfhTZx",
	Snow = true,
	ScalePercent = 100,
	ToggleKey = Enum.KeyCode.RightControl,
})

local HomeTab = Window:CreateTab({ id = "Beranda", en = "Dashboard" }, "grid")
HomeTab:AddBanner(
	{ id = "Selamat datang, " .. LocalPlayer.DisplayName .. "!", en = "Welcome, " .. LocalPlayer.DisplayName .. "!" },
	{
		id = "Raelhub • Made by Realx13 — Mendukung Bahasa Indonesia & English secara real-time di HP maupun PC.",
		en = "Raelhub • Made by Realx13 — Live Indonesian & English support across Mobile Touch & Desktop PC.",
	}
)
HomeTab:AddSection({ id = "Kontrol Utama", en = "Core Controls" })
HomeTab:AddToggle(
	{ id = "Mode Performa Responsif", en = "Responsive Performance Mode" },
	{ id = "Optimalkan transisi dan respons antarmuka secara langsung", en = "Optimize transitions and panel responsiveness in real time" },
	true,
	function(on)
		Window:Notify(
			"Raelhub",
			{
				id = "Mode Performa: " .. (on and "Aktif" or "Nonaktif"),
				en = "Performance Mode: " .. (on and "Enabled" or "Disabled"),
			},
			2.2
		)
	end
)
HomeTab:AddToggle(
	{ id = "Sinkronisasi Otomatis", en = "Auto Synchronization" },
	{ id = "Jalankan antrean tugas terjadwal di latar belakang", en = "Run scheduled background task queues seamlessly" },
	false,
	function(on)
		Window:Notify(
			{ id = "Sinkronisasi", en = "Synchronization" },
			{
				id = "Status: " .. (on and "Berjalan" or "Berhenti"),
				en = "Status: " .. (on and "Running" or "Stopped"),
			},
			2.2
		)
	end
)
HomeTab:AddCycle(
	{ id = "Prioritas Eksekusi", en = "Execution Priority" },
	{
		{ id = "Seimbang", en = "Balanced" },
		{ id = "Cepat", en = "Fast" },
		{ id = "Hemat Daya", en = "Power Saver" },
	},
	1,
	function(opt)
		Window:Notify(
			{ id = "Prioritas", en = "Priority" },
			{ id = "Mode diubah ke: " .. opt, en = "Mode switched to: " .. opt },
			2
		)
	end
)
HomeTab:AddButton(
	{ id = "Uji Notifikasi Glass", en = "Test Glass Notification" },
	{ id = "Tampilkan pratinjau kartu notifikasi dwibahasa", en = "Show a bilingual animated toast notification preview" },
	{ id = "Uji Coba", en = "Preview" },
	function()
		Window:Notify(
			"Raelhub",
			{
				id = "Made by Realx13 • Logo Raelhub & profil avatar pemain aktif.",
				en = "Made by Realx13 • Raelhub logo & player avatar active.",
			},
			3
		)
	end
)

local ConfigTab = Window:CreateTab({ id = "Tampilan", en = "Appearance" }, "sliders")
ConfigTab:AddSection({ id = "Bahasa & Ukuran UI", en = "Language & UI Scale" })

local langCycle = ConfigTab:AddCycle(
	{ id = "Bahasa Antarmuka", en = "Interface Language" },
	{ "Indonesia", "English" },
	1,
	function(_, idx)
		Window:SetLanguage(idx == 2 and "en" or "id")
		Window:Notify(
			{ id = "Bahasa Diubah", en = "Language Updated" },
			{ id = "Bahasa aktif: Indonesia", en = "Active language: English" },
			2.2
		)
	end
)
Window:OnLanguageChanged(function(lang)
	langCycle:SetIndex(lang == "en" and 2 or 1, false)
end)

ConfigTab:AddSlider(
	{ id = "Skala Ukuran UI (%)", en = "UI Size Scale (%)" },
	75,
	140,
	100,
	5,
	function(pct)
		Window:SetScalePercent(pct)
	end
)

ConfigTab:AddSection({ id = "Tema & Efek Visual", en = "Theme & Visual Effects" })
ConfigTab:AddToggle(
	{ id = "Efek Partikel Salju", en = "Snow Particle Effect" },
	{ id = "Salju ringan hemat memori (auto-pause saat ditutup)", en = "Zero-lag pooled snow flakes (auto-pauses when minimized)" },
	true,
	function(on)
		Window:SetSnow(on)
	end
)
ConfigTab:AddDropdown(
	{ id = "Tema Warna Live", en = "Live Color Theme" },
	{ "Obsidian Mono", "Raelhub Neon", "Cyber Indigo", "Emerald Pulse", "Crimson Gold", "Sakura Neon" },
	1,
	function(themeName)
		Window:SetTheme(themeName)
		Window:Notify(
			{ id = "Tema Diperbarui", en = "Theme Updated" },
			{ id = "Palet aktif: " .. themeName, en = "Active palette: " .. themeName },
			2.2
		)
	end
)
ConfigTab:AddKeybind(
	{ id = "Tombol Toggle UI", en = "UI Toggle Keybind" },
	Enum.KeyCode.RightControl,
	function(newKey)
		Window:SetToggleKey(newKey)
		Window:Notify(
			{ id = "Keybind Diperbarui", en = "Keybind Updated" },
			{ id = "Tombol baru: " .. newKey.Name, en = "New toggle key: " .. newKey.Name },
			2.2
		)
	end
)

local InfoTab = Window:CreateTab({ id = "Tentang", en = "About" }, "info")
InfoTab:AddBanner(
	"Raelhub  •  Made by Realx13",
	{
		id = "Profil pengguna otomatis menampilkan avatar & nama setiap pemain yang menjalankan script ini.",
		en = "User profile automatically displays the avatar headshot & name of whoever runs this script.",
	}
)
InfoTab:AddSection({ id = "Komunitas & Pembuat", en = "Community & Creator" })
InfoTab:AddButton(
	{ id = "Gabung Server Discord Raelhub", en = "Join Raelhub Discord Server" },
	"https://discord.gg/m6fvfhTZx",
	{ id = "Salin Link", en = "Copy Link" },
	function()
		Window:CopyDiscord()
	end
)
InfoTab:AddButton(
	{ id = "Kredit Pembuat", en = "Creator Credits" },
	"Raelhub • Made by Realx13",
	"Info",
	function()
		Window:Notify(
			"Raelhub",
			{
				id = "Dibuat oleh Realx13 • Siap untuk HP & PC.",
				en = "Made by Realx13 • Ready for Mobile & PC.",
			},
			2.8
		)
	end
)

Window:Notify(
	"Raelhub • Made by Realx13",
	{
		id = "Klik ID / EN di pojok atas untuk ganti bahasa kapan saja.",
		en = "Click ID / EN on the top bar to switch language anytime.",
	},
	3.5
)

return Raelhub
