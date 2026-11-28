-- crackhub 1.0 - self-contained Airflow + player visuals.
-- Airflow Interface by 4lpaca, MIT. Original author attribution is retained below.
local env = (getgenv and getgenv()) or _G
if type(env.__sniperHub) == "function" then pcall(env.__sniperHub) end
local airflowConnections = {}
local airflowWindows = {}
local function __sniperHubConnect(signal, callback)
    local connection = signal:Connect(callback)
    table.insert(airflowConnections, connection)
    return connection
end
local Airflow = (function()
--[[
    		Airflow Interface

    Author: 4lpaca
    License: MIT
    Github: https://github.com/4lpaca-pin/Airflow
--]]

-- Exploit Environment --
local cloneref = cloneref or function(i) return i; end;
local cloenfunction = cloenfunction or function(...) return ...; end;
local hookfunction = hookfunction or function(a,b) return a; end;
local getgenv = getgenv or getfenv;
local protect_gui = protect_gui or protectgui or (syn and syn.protect_gui) or function() end;

-- Services --
local TextService = game:GetService('TextService');
local TweenService = game:GetService('TweenService');
local RunService = game:GetService('RunService');
local Players = game:GetService('Players');
local UserInputService = game:GetService('UserInputService');
local Client = Players.LocalPlayer;
local Mouse = Client:GetMouse();
local CurrentCamera = workspace.CurrentCamera;
local AirflowUI = Instance.new("ScreenGui");
local _,CoreGui = xpcall(function()
	return (gethui and gethui()) or game:GetService("CoreGui"):FindFirstChild("RobloxGui");
end,function()
	return Client.PlayerGui;
end);

do
	AirflowUI.Name = "crackhub_sniper_ui"; AirflowUI.DisplayOrder = 2147483000;
	AirflowUI.Parent = CoreGui;
	AirflowUI.ResetOnSpawn = false;
	AirflowUI.ZIndexBehavior = Enum.ZIndexBehavior.Global;
	AirflowUI.IgnoreGuiInset = true;

	protect_gui(AirflowUI);
end;

-- Airflow --
local Airflow = {
	Version = "1.2",
	ScreenGui = AirflowUI,
	Config = {
		Scale = UDim2.new(0.1, 515, 0.1, (UserInputService.TouchEnabled and 345) or 395),
		Hightlight = Color3.fromRGB(163, 128, 216),
		Logo = "rbxassetid://0",
		Keybind = "Delete",
		Resizable = false,
		UnlockMouse = false,
		IconSize = 20,
	},
	FileManager = {},
	Features = {},
	Lucide = {
		["lucide-accessibility"] = "rbxassetid://10709751939",
		["lucide-activity"] = "rbxassetid://10709752035",
		["lucide-air-vent"] = "rbxassetid://10709752131",
		["lucide-airplay"] = "rbxassetid://10709752254",
		["lucide-alarm-check"] = "rbxassetid://10709752405",
		["lucide-alarm-clock"] = "rbxassetid://10709752630",
		["lucide-alarm-clock-off"] = "rbxassetid://10709752508",
		["lucide-alarm-minus"] = "rbxassetid://10709752732",
		["lucide-alarm-plus"] = "rbxassetid://10709752825",
		["lucide-album"] = "rbxassetid://10709752906",
		["lucide-alert-circle"] = "rbxassetid://10709752996",
		["lucide-alert-octagon"] = "rbxassetid://10709753064",
		["lucide-alert-triangle"] = "rbxassetid://10709753149",
		["lucide-align-center"] = "rbxassetid://10709753570",
		["lucide-align-center-horizontal"] = "rbxassetid://10709753272",
		["lucide-align-center-vertical"] = "rbxassetid://10709753421",
		["lucide-align-end-horizontal"] = "rbxassetid://10709753692",
		["lucide-align-end-vertical"] = "rbxassetid://10709753808",
		["lucide-align-horizontal-distribute-center"] = "rbxassetid://10747779791",
		["lucide-align-horizontal-distribute-end"] = "rbxassetid://10747784534",
		["lucide-align-horizontal-distribute-start"] = "rbxassetid://10709754118",
		["lucide-align-horizontal-justify-center"] = "rbxassetid://10709754204",
		["lucide-align-horizontal-justify-end"] = "rbxassetid://10709754317",
		["lucide-align-horizontal-justify-start"] = "rbxassetid://10709754436",
		["lucide-align-horizontal-space-around"] = "rbxassetid://10709754590",
		["lucide-align-horizontal-space-between"] = "rbxassetid://10709754749",
		["lucide-align-justify"] = "rbxassetid://10709759610",
		["lucide-align-left"] = "rbxassetid://10709759764",
		["lucide-align-right"] = "rbxassetid://10709759895",
		["lucide-align-start-horizontal"] = "rbxassetid://10709760051",
		["lucide-align-start-vertical"] = "rbxassetid://10709760244",
		["lucide-align-vertical-distribute-center"] = "rbxassetid://10709760351",
		["lucide-align-vertical-distribute-end"] = "rbxassetid://10709760434",
		["lucide-align-vertical-distribute-start"] = "rbxassetid://10709760612",
		["lucide-align-vertical-justify-center"] = "rbxassetid://10709760814",
		["lucide-align-vertical-justify-end"] = "rbxassetid://10709761003",
		["lucide-align-vertical-justify-start"] = "rbxassetid://10709761176",
		["lucide-align-vertical-space-around"] = "rbxassetid://10709761324",
		["lucide-align-vertical-space-between"] = "rbxassetid://10709761434",
		["lucide-anchor"] = "rbxassetid://10709761530",
		["lucide-angry"] = "rbxassetid://10709761629",
		["lucide-annoyed"] = "rbxassetid://10709761722",
		["lucide-aperture"] = "rbxassetid://10709761813",
		["lucide-apple"] = "rbxassetid://10709761889",
		["lucide-archive"] = "rbxassetid://10709762233",
		["lucide-archive-restore"] = "rbxassetid://10709762058",
		["lucide-armchair"] = "rbxassetid://10709762327",
		["lucide-arrow-big-down"] = "rbxassetid://10747796644",
		["lucide-arrow-big-left"] = "rbxassetid://10709762574",
		["lucide-arrow-big-right"] = "rbxassetid://10709762727",
		["lucide-arrow-big-up"] = "rbxassetid://10709762879",
		["lucide-arrow-down"] = "rbxassetid://10709767827",
		["lucide-arrow-down-circle"] = "rbxassetid://10709763034",
		["lucide-arrow-down-left"] = "rbxassetid://10709767656",
		["lucide-arrow-down-right"] = "rbxassetid://10709767750",
		["lucide-arrow-left"] = "rbxassetid://10709768114",
		["lucide-arrow-left-circle"] = "rbxassetid://10709767936",
		["lucide-arrow-left-right"] = "rbxassetid://10709768019",
		["lucide-arrow-right"] = "rbxassetid://10709768347",
		["lucide-arrow-right-circle"] = "rbxassetid://10709768226",
		["lucide-arrow-up"] = "rbxassetid://10709768939",
		["lucide-arrow-up-circle"] = "rbxassetid://10709768432",
		["lucide-arrow-up-down"] = "rbxassetid://10709768538",
		["lucide-arrow-up-left"] = "rbxassetid://10709768661",
		["lucide-arrow-up-right"] = "rbxassetid://10709768787",
		["lucide-asterisk"] = "rbxassetid://10709769095",
		["lucide-at-sign"] = "rbxassetid://10709769286",
		["lucide-award"] = "rbxassetid://10709769406",
		["lucide-axe"] = "rbxassetid://10709769508",
		["lucide-axis-3d"] = "rbxassetid://10709769598",
		["lucide-baby"] = "rbxassetid://10709769732",
		["lucide-backpack"] = "rbxassetid://10709769841",
		["lucide-baggage-claim"] = "rbxassetid://10709769935",
		["lucide-banana"] = "rbxassetid://10709770005",
		["lucide-banknote"] = "rbxassetid://10709770178",
		["lucide-bar-chart"] = "rbxassetid://10709773755",
		["lucide-bar-chart-2"] = "rbxassetid://10709770317",
		["lucide-bar-chart-3"] = "rbxassetid://10709770431",
		["lucide-bar-chart-4"] = "rbxassetid://10709770560",
		["lucide-bar-chart-horizontal"] = "rbxassetid://10709773669",
		["lucide-barcode"] = "rbxassetid://10747360675",
		["lucide-baseline"] = "rbxassetid://10709773863",
		["lucide-bath"] = "rbxassetid://10709773963",
		["lucide-battery"] = "rbxassetid://10709774640",
		["lucide-battery-charging"] = "rbxassetid://10709774068",
		["lucide-battery-full"] = "rbxassetid://10709774206",
		["lucide-battery-low"] = "rbxassetid://10709774370",
		["lucide-battery-medium"] = "rbxassetid://10709774513",
		["lucide-beaker"] = "rbxassetid://10709774756",
		["lucide-bed"] = "rbxassetid://10709775036",
		["lucide-bed-double"] = "rbxassetid://10709774864",
		["lucide-bed-single"] = "rbxassetid://10709774968",
		["lucide-beer"] = "rbxassetid://10709775167",
		["lucide-bell"] = "rbxassetid://10709775704",
		["lucide-bell-minus"] = "rbxassetid://10709775241",
		["lucide-bell-off"] = "rbxassetid://10709775320",
		["lucide-bell-plus"] = "rbxassetid://10709775448",
		["lucide-bell-ring"] = "rbxassetid://10709775560",
		["lucide-bike"] = "rbxassetid://10709775894",
		["lucide-binary"] = "rbxassetid://10709776050",
		["lucide-bitcoin"] = "rbxassetid://10709776126",
		["lucide-bluetooth"] = "rbxassetid://10709776655",
		["lucide-bluetooth-connected"] = "rbxassetid://10709776240",
		["lucide-bluetooth-off"] = "rbxassetid://10709776344",
		["lucide-bluetooth-searching"] = "rbxassetid://10709776501",
		["lucide-bold"] = "rbxassetid://10747813908",
		["lucide-bomb"] = "rbxassetid://10709781460",
		["lucide-bone"] = "rbxassetid://10709781605",
		["lucide-book"] = "rbxassetid://10709781824",
		["lucide-book-open"] = "rbxassetid://10709781717",
		["lucide-bookmark"] = "rbxassetid://10709782154",
		["lucide-bookmark-minus"] = "rbxassetid://10709781919",
		["lucide-bookmark-plus"] = "rbxassetid://10709782044",
		["lucide-bot"] = "rbxassetid://10709782230",
		["lucide-box"] = "rbxassetid://10709782497",
		["lucide-box-select"] = "rbxassetid://10709782342",
		["lucide-boxes"] = "rbxassetid://10709782582",
		["lucide-briefcase"] = "rbxassetid://10709782662",
		["lucide-brush"] = "rbxassetid://10709782758",
		["lucide-bug"] = "rbxassetid://10709782845",
		["lucide-building"] = "rbxassetid://10709783051",
		["lucide-building-2"] = "rbxassetid://10709782939",
		["lucide-bus"] = "rbxassetid://10709783137",
		["lucide-cake"] = "rbxassetid://10709783217",
		["lucide-calculator"] = "rbxassetid://10709783311",
		["lucide-calendar"] = "rbxassetid://10709789505",
		["lucide-calendar-check"] = "rbxassetid://10709783474",
		["lucide-calendar-check-2"] = "rbxassetid://10709783392",
		["lucide-calendar-clock"] = "rbxassetid://10709783577",
		["lucide-calendar-days"] = "rbxassetid://10709783673",
		["lucide-calendar-heart"] = "rbxassetid://10709783835",
		["lucide-calendar-minus"] = "rbxassetid://10709783959",
		["lucide-calendar-off"] = "rbxassetid://10709788784",
		["lucide-calendar-plus"] = "rbxassetid://10709788937",
		["lucide-calendar-range"] = "rbxassetid://10709789053",
		["lucide-calendar-search"] = "rbxassetid://10709789200",
		["lucide-calendar-x"] = "rbxassetid://10709789407",
		["lucide-calendar-x-2"] = "rbxassetid://10709789329",
		["lucide-camera"] = "rbxassetid://10709789686",
		["lucide-camera-off"] = "rbxassetid://10747822677",
		["lucide-car"] = "rbxassetid://10709789810",
		["lucide-carrot"] = "rbxassetid://10709789960",
		["lucide-cast"] = "rbxassetid://10709790097",
		["lucide-charge"] = "rbxassetid://10709790202",
		["lucide-check"] = "rbxassetid://10709790644",
		["lucide-check-circle"] = "rbxassetid://10709790387",
		["lucide-check-circle-2"] = "rbxassetid://10709790298",
		["lucide-check-square"] = "rbxassetid://10709790537",
		["lucide-chef-hat"] = "rbxassetid://10709790757",
		["lucide-cherry"] = "rbxassetid://10709790875",
		["lucide-chevron-down"] = "rbxassetid://10709790948",
		["lucide-chevron-first"] = "rbxassetid://10709791015",
		["lucide-chevron-last"] = "rbxassetid://10709791130",
		["lucide-chevron-left"] = "rbxassetid://10709791281",
		["lucide-chevron-right"] = "rbxassetid://10709791437",
		["lucide-chevron-up"] = "rbxassetid://10709791523",
		["lucide-chevrons-down"] = "rbxassetid://10709796864",
		["lucide-chevrons-down-up"] = "rbxassetid://10709791632",
		["lucide-chevrons-left"] = "rbxassetid://10709797151",
		["lucide-chevrons-left-right"] = "rbxassetid://10709797006",
		["lucide-chevrons-right"] = "rbxassetid://10709797382",
		["lucide-chevrons-right-left"] = "rbxassetid://10709797274",
		["lucide-chevrons-up"] = "rbxassetid://10709797622",
		["lucide-chevrons-up-down"] = "rbxassetid://10709797508",
		["lucide-chrome"] = "rbxassetid://10709797725",
		["lucide-circle"] = "rbxassetid://10709798174",
		["lucide-circle-dot"] = "rbxassetid://10709797837",
		["lucide-circle-ellipsis"] = "rbxassetid://10709797985",
		["lucide-circle-slashed"] = "rbxassetid://10709798100",
		["lucide-citrus"] = "rbxassetid://10709798276",
		["lucide-clapperboard"] = "rbxassetid://10709798350",
		["lucide-clipboard"] = "rbxassetid://10709799288",
		["lucide-clipboard-check"] = "rbxassetid://10709798443",
		["lucide-clipboard-copy"] = "rbxassetid://10709798574",
		["lucide-clipboard-edit"] = "rbxassetid://10709798682",
		["lucide-clipboard-list"] = "rbxassetid://10709798792",
		["lucide-clipboard-signature"] = "rbxassetid://10709798890",
		["lucide-clipboard-type"] = "rbxassetid://10709798999",
		["lucide-clipboard-x"] = "rbxassetid://10709799124",
		["lucide-clock"] = "rbxassetid://10709805144",
		["lucide-clock-1"] = "rbxassetid://10709799535",
		["lucide-clock-10"] = "rbxassetid://10709799718",
		["lucide-clock-11"] = "rbxassetid://10709799818",
		["lucide-clock-12"] = "rbxassetid://10709799962",
		["lucide-clock-2"] = "rbxassetid://10709803876",
		["lucide-clock-3"] = "rbxassetid://10709803989",
		["lucide-clock-4"] = "rbxassetid://10709804164",
		["lucide-clock-5"] = "rbxassetid://10709804291",
		["lucide-clock-6"] = "rbxassetid://10709804435",
		["lucide-clock-7"] = "rbxassetid://10709804599",
		["lucide-clock-8"] = "rbxassetid://10709804784",
		["lucide-clock-9"] = "rbxassetid://10709804996",
		["lucide-cloud"] = "rbxassetid://10709806740",
		["lucide-cloud-cog"] = "rbxassetid://10709805262",
		["lucide-cloud-drizzle"] = "rbxassetid://10709805371",
		["lucide-cloud-fog"] = "rbxassetid://10709805477",
		["lucide-cloud-hail"] = "rbxassetid://10709805596",
		["lucide-cloud-lightning"] = "rbxassetid://10709805727",
		["lucide-cloud-moon"] = "rbxassetid://10709805942",
		["lucide-cloud-moon-rain"] = "rbxassetid://10709805838",
		["lucide-cloud-off"] = "rbxassetid://10709806060",
		["lucide-cloud-rain"] = "rbxassetid://10709806277",
		["lucide-cloud-rain-wind"] = "rbxassetid://10709806166",
		["lucide-cloud-snow"] = "rbxassetid://10709806374",
		["lucide-cloud-sun"] = "rbxassetid://10709806631",
		["lucide-cloud-sun-rain"] = "rbxassetid://10709806475",
		["lucide-cloudy"] = "rbxassetid://10709806859",
		["lucide-clover"] = "rbxassetid://10709806995",
		["lucide-code"] = "rbxassetid://10709810463",
		["lucide-code-2"] = "rbxassetid://10709807111",
		["lucide-codepen"] = "rbxassetid://10709810534",
		["lucide-codesandbox"] = "rbxassetid://10709810676",
		["lucide-coffee"] = "rbxassetid://10709810814",
		["lucide-cog"] = "rbxassetid://10709810948",
		["lucide-coins"] = "rbxassetid://10709811110",
		["lucide-columns"] = "rbxassetid://10709811261",
		["lucide-command"] = "rbxassetid://10709811365",
		["lucide-compass"] = "rbxassetid://10709811445",
		["lucide-component"] = "rbxassetid://10709811595",
		["lucide-concierge-bell"] = "rbxassetid://10709811706",
		["lucide-connection"] = "rbxassetid://10747361219",
		["lucide-contact"] = "rbxassetid://10709811834",
		["lucide-contrast"] = "rbxassetid://10709811939",
		["lucide-cookie"] = "rbxassetid://10709812067",
		["lucide-copy"] = "rbxassetid://10709812159",
		["lucide-copyleft"] = "rbxassetid://10709812251",
		["lucide-copyright"] = "rbxassetid://10709812311",
		["lucide-corner-down-left"] = "rbxassetid://10709812396",
		["lucide-corner-down-right"] = "rbxassetid://10709812485",
		["lucide-corner-left-down"] = "rbxassetid://10709812632",
		["lucide-corner-left-up"] = "rbxassetid://10709812784",
		["lucide-corner-right-down"] = "rbxassetid://10709812939",
		["lucide-corner-right-up"] = "rbxassetid://10709813094",
		["lucide-corner-up-left"] = "rbxassetid://10709813185",
		["lucide-corner-up-right"] = "rbxassetid://10709813281",
		["lucide-cpu"] = "rbxassetid://10709813383",
		["lucide-croissant"] = "rbxassetid://10709818125",
		["lucide-crop"] = "rbxassetid://10709818245",
		["lucide-cross"] = "rbxassetid://10709818399",
		["lucide-crosshair"] = "rbxassetid://10709818534",
		["lucide-crown"] = "rbxassetid://10709818626",
		["lucide-cup-soda"] = "rbxassetid://10709818763",
		["lucide-curly-braces"] = "rbxassetid://10709818847",
		["lucide-currency"] = "rbxassetid://10709818931",
		["lucide-database"] = "rbxassetid://10709818996",
		["lucide-delete"] = "rbxassetid://10709819059",
		["lucide-diamond"] = "rbxassetid://10709819149",
		["lucide-dice-1"] = "rbxassetid://10709819266",
		["lucide-dice-2"] = "rbxassetid://10709819361",
		["lucide-dice-3"] = "rbxassetid://10709819508",
		["lucide-dice-4"] = "rbxassetid://10709819670",
		["lucide-dice-5"] = "rbxassetid://10709819801",
		["lucide-dice-6"] = "rbxassetid://10709819896",
		["lucide-dices"] = "rbxassetid://10723343321",
		["lucide-diff"] = "rbxassetid://10723343416",
		["lucide-disc"] = "rbxassetid://10723343537",
		["lucide-divide"] = "rbxassetid://10723343805",
		["lucide-divide-circle"] = "rbxassetid://10723343636",
		["lucide-divide-square"] = "rbxassetid://10723343737",
		["lucide-dollar-sign"] = "rbxassetid://10723343958",
		["lucide-download"] = "rbxassetid://10723344270",
		["lucide-download-cloud"] = "rbxassetid://10723344088",
		["lucide-droplet"] = "rbxassetid://10723344432",
		["lucide-droplets"] = "rbxassetid://10734883356",
		["lucide-drumstick"] = "rbxassetid://10723344737",
		["lucide-edit"] = "rbxassetid://10734883598",
		["lucide-edit-2"] = "rbxassetid://10723344885",
		["lucide-edit-3"] = "rbxassetid://10723345088",
		["lucide-egg"] = "rbxassetid://10723345518",
		["lucide-egg-fried"] = "rbxassetid://10723345347",
		["lucide-electricity"] = "rbxassetid://10723345749",
		["lucide-electricity-off"] = "rbxassetid://10723345643",
		["lucide-equal"] = "rbxassetid://10723345990",
		["lucide-equal-not"] = "rbxassetid://10723345866",
		["lucide-eraser"] = "rbxassetid://10723346158",
		["lucide-euro"] = "rbxassetid://10723346372",
		["lucide-expand"] = "rbxassetid://10723346553",
		["lucide-external-link"] = "rbxassetid://10723346684",
		["lucide-eye"] = "rbxassetid://10723346959",
		["lucide-eye-off"] = "rbxassetid://10723346871",
		["lucide-factory"] = "rbxassetid://10723347051",
		["lucide-fan"] = "rbxassetid://10723354359",
		["lucide-fast-forward"] = "rbxassetid://10723354521",
		["lucide-feather"] = "rbxassetid://10723354671",
		["lucide-figma"] = "rbxassetid://10723354801",
		["lucide-file"] = "rbxassetid://10723374641",
		["lucide-file-archive"] = "rbxassetid://10723354921",
		["lucide-file-audio"] = "rbxassetid://10723355148",
		["lucide-file-audio-2"] = "rbxassetid://10723355026",
		["lucide-file-axis-3d"] = "rbxassetid://10723355272",
		["lucide-file-badge"] = "rbxassetid://10723355622",
		["lucide-file-badge-2"] = "rbxassetid://10723355451",
		["lucide-file-bar-chart"] = "rbxassetid://10723355887",
		["lucide-file-bar-chart-2"] = "rbxassetid://10723355746",
		["lucide-file-box"] = "rbxassetid://10723355989",
		["lucide-file-check"] = "rbxassetid://10723356210",
		["lucide-file-check-2"] = "rbxassetid://10723356100",
		["lucide-file-clock"] = "rbxassetid://10723356329",
		["lucide-file-code"] = "rbxassetid://10723356507",
		["lucide-file-cog"] = "rbxassetid://10723356830",
		["lucide-file-cog-2"] = "rbxassetid://10723356676",
		["lucide-file-diff"] = "rbxassetid://10723357039",
		["lucide-file-digit"] = "rbxassetid://10723357151",
		["lucide-file-down"] = "rbxassetid://10723357322",
		["lucide-file-edit"] = "rbxassetid://10723357495",
		["lucide-file-heart"] = "rbxassetid://10723357637",
		["lucide-file-image"] = "rbxassetid://10723357790",
		["lucide-file-input"] = "rbxassetid://10723357933",
		["lucide-file-json"] = "rbxassetid://10723364435",
		["lucide-file-json-2"] = "rbxassetid://10723364361",
		["lucide-file-key"] = "rbxassetid://10723364605",
		["lucide-file-key-2"] = "rbxassetid://10723364515",
		["lucide-file-line-chart"] = "rbxassetid://10723364725",
		["lucide-file-lock"] = "rbxassetid://10723364957",
		["lucide-file-lock-2"] = "rbxassetid://10723364861",
		["lucide-file-minus"] = "rbxassetid://10723365254",
		["lucide-file-minus-2"] = "rbxassetid://10723365086",
		["lucide-file-output"] = "rbxassetid://10723365457",
		["lucide-file-pie-chart"] = "rbxassetid://10723365598",
		["lucide-file-plus"] = "rbxassetid://10723365877",
		["lucide-file-plus-2"] = "rbxassetid://10723365766",
		["lucide-file-question"] = "rbxassetid://10723365987",
		["lucide-file-scan"] = "rbxassetid://10723366167",
		["lucide-file-search"] = "rbxassetid://10723366550",
		["lucide-file-search-2"] = "rbxassetid://10723366340",
		["lucide-file-signature"] = "rbxassetid://10723366741",
		["lucide-file-spreadsheet"] = "rbxassetid://10723366962",
		["lucide-file-symlink"] = "rbxassetid://10723367098",
		["lucide-file-terminal"] = "rbxassetid://10723367244",
		["lucide-file-text"] = "rbxassetid://10723367380",
		["lucide-file-type"] = "rbxassetid://10723367606",
		["lucide-file-type-2"] = "rbxassetid://10723367509",
		["lucide-file-up"] = "rbxassetid://10723367734",
		["lucide-file-video"] = "rbxassetid://10723373884",
		["lucide-file-video-2"] = "rbxassetid://10723367834",
		["lucide-file-volume"] = "rbxassetid://10723374172",
		["lucide-file-volume-2"] = "rbxassetid://10723374030",
		["lucide-file-warning"] = "rbxassetid://10723374276",
		["lucide-file-x"] = "rbxassetid://10723374544",
		["lucide-file-x-2"] = "rbxassetid://10723374378",
		["lucide-files"] = "rbxassetid://10723374759",
		["lucide-film"] = "rbxassetid://10723374981",
		["lucide-filter"] = "rbxassetid://10723375128",
		["lucide-fingerprint"] = "rbxassetid://10723375250",
		["lucide-flag"] = "rbxassetid://10723375890",
		["lucide-flag-off"] = "rbxassetid://10723375443",
		["lucide-flag-triangle-left"] = "rbxassetid://10723375608",
		["lucide-flag-triangle-right"] = "rbxassetid://10723375727",
		["lucide-flame"] = "rbxassetid://10723376114",
		["lucide-flashlight"] = "rbxassetid://10723376471",
		["lucide-flashlight-off"] = "rbxassetid://10723376365",
		["lucide-flask-conical"] = "rbxassetid://10734883986",
		["lucide-flask-round"] = "rbxassetid://10723376614",
		["lucide-flip-horizontal"] = "rbxassetid://10723376884",
		["lucide-flip-horizontal-2"] = "rbxassetid://10723376745",
		["lucide-flip-vertical"] = "rbxassetid://10723377138",
		["lucide-flip-vertical-2"] = "rbxassetid://10723377026",
		["lucide-flower"] = "rbxassetid://10747830374",
		["lucide-flower-2"] = "rbxassetid://10723377305",
		["lucide-focus"] = "rbxassetid://10723377537",
		["lucide-folder"] = "rbxassetid://10723387563",
		["lucide-folder-archive"] = "rbxassetid://10723384478",
		["lucide-folder-check"] = "rbxassetid://10723384605",
		["lucide-folder-clock"] = "rbxassetid://10723384731",
		["lucide-folder-closed"] = "rbxassetid://10723384893",
		["lucide-folder-cog"] = "rbxassetid://10723385213",
		["lucide-folder-cog-2"] = "rbxassetid://10723385036",
		["lucide-folder-down"] = "rbxassetid://10723385338",
		["lucide-folder-edit"] = "rbxassetid://10723385445",
		["lucide-folder-heart"] = "rbxassetid://10723385545",
		["lucide-folder-input"] = "rbxassetid://10723385721",
		["lucide-folder-key"] = "rbxassetid://10723385848",
		["lucide-folder-lock"] = "rbxassetid://10723386005",
		["lucide-folder-minus"] = "rbxassetid://10723386127",
		["lucide-folder-open"] = "rbxassetid://10723386277",
		["lucide-folder-output"] = "rbxassetid://10723386386",
		["lucide-folder-plus"] = "rbxassetid://10723386531",
		["lucide-folder-search"] = "rbxassetid://10723386787",
		["lucide-folder-search-2"] = "rbxassetid://10723386674",
		["lucide-folder-symlink"] = "rbxassetid://10723386930",
		["lucide-folder-tree"] = "rbxassetid://10723387085",
		["lucide-folder-up"] = "rbxassetid://10723387265",
		["lucide-folder-x"] = "rbxassetid://10723387448",
		["lucide-folders"] = "rbxassetid://10723387721",
		["lucide-form-input"] = "rbxassetid://10723387841",
		["lucide-forward"] = "rbxassetid://10723388016",
		["lucide-frame"] = "rbxassetid://10723394389",
		["lucide-framer"] = "rbxassetid://10723394565",
		["lucide-frown"] = "rbxassetid://10723394681",
		["lucide-fuel"] = "rbxassetid://10723394846",
		["lucide-function-square"] = "rbxassetid://10723395041",
		["lucide-gamepad"] = "rbxassetid://10723395457",
		["lucide-gamepad-2"] = "rbxassetid://10723395215",
		["lucide-gauge"] = "rbxassetid://10723395708",
		["lucide-gavel"] = "rbxassetid://10723395896",
		["lucide-gem"] = "rbxassetid://10723396000",
		["lucide-ghost"] = "rbxassetid://10723396107",
		["lucide-gift"] = "rbxassetid://10723396402",
		["lucide-gift-card"] = "rbxassetid://10723396225",
		["lucide-git-branch"] = "rbxassetid://10723396676",
		["lucide-git-branch-plus"] = "rbxassetid://10723396542",
		["lucide-git-commit"] = "rbxassetid://10723396812",
		["lucide-git-compare"] = "rbxassetid://10723396954",
		["lucide-git-fork"] = "rbxassetid://10723397049",
		["lucide-git-merge"] = "rbxassetid://10723397165",
		["lucide-git-pull-request"] = "rbxassetid://10723397431",
		["lucide-git-pull-request-closed"] = "rbxassetid://10723397268",
		["lucide-git-pull-request-draft"] = "rbxassetid://10734884302",
		["lucide-glass"] = "rbxassetid://10723397788",
		["lucide-glass-2"] = "rbxassetid://10723397529",
		["lucide-glass-water"] = "rbxassetid://10723397678",
		["lucide-glasses"] = "rbxassetid://10723397895",
		["lucide-globe"] = "rbxassetid://10723404337",
		["lucide-globe-2"] = "rbxassetid://10723398002",
		["lucide-grab"] = "rbxassetid://10723404472",
		["lucide-graduation-cap"] = "rbxassetid://10723404691",
		["lucide-grape"] = "rbxassetid://10723404822",
		["lucide-grid"] = "rbxassetid://10723404936",
		["lucide-grip-horizontal"] = "rbxassetid://10723405089",
		["lucide-grip-vertical"] = "rbxassetid://10723405236",
		["lucide-hammer"] = "rbxassetid://10723405360",
		["lucide-hand"] = "rbxassetid://10723405649",
		["lucide-hand-metal"] = "rbxassetid://10723405508",
		["lucide-hard-drive"] = "rbxassetid://10723405749",
		["lucide-hard-hat"] = "rbxassetid://10723405859",
		["lucide-hash"] = "rbxassetid://10723405975",
		["lucide-haze"] = "rbxassetid://10723406078",
		["lucide-headphones"] = "rbxassetid://10723406165",
		["lucide-heart"] = "rbxassetid://10723406885",
		["lucide-heart-crack"] = "rbxassetid://10723406299",
		["lucide-heart-handshake"] = "rbxassetid://10723406480",
		["lucide-heart-off"] = "rbxassetid://10723406662",
		["lucide-heart-pulse"] = "rbxassetid://10723406795",
		["lucide-help-circle"] = "rbxassetid://10723406988",
		["lucide-hexagon"] = "rbxassetid://10723407092",
		["lucide-highlighter"] = "rbxassetid://10723407192",
		["lucide-history"] = "rbxassetid://10723407335",
		["lucide-home"] = "rbxassetid://10723407389",
		["lucide-hourglass"] = "rbxassetid://10723407498",
		["lucide-ice-cream"] = "rbxassetid://10723414308",
		["lucide-image"] = "rbxassetid://10723415040",
		["lucide-image-minus"] = "rbxassetid://10723414487",
		["lucide-image-off"] = "rbxassetid://10723414677",
		["lucide-image-plus"] = "rbxassetid://10723414827",
		["lucide-import"] = "rbxassetid://10723415205",
		["lucide-inbox"] = "rbxassetid://10723415335",
		["lucide-indent"] = "rbxassetid://10723415494",
		["lucide-indian-rupee"] = "rbxassetid://10723415642",
		["lucide-infinity"] = "rbxassetid://10723415766",
		["lucide-info"] = "rbxassetid://10723415903",
		["lucide-inspect"] = "rbxassetid://10723416057",
		["lucide-italic"] = "rbxassetid://10723416195",
		["lucide-japanese-yen"] = "rbxassetid://10723416363",
		["lucide-joystick"] = "rbxassetid://10723416527",
		["lucide-key"] = "rbxassetid://10723416652",
		["lucide-keyboard"] = "rbxassetid://10723416765",
		["lucide-lamp"] = "rbxassetid://10723417513",
		["lucide-lamp-ceiling"] = "rbxassetid://10723416922",
		["lucide-lamp-desk"] = "rbxassetid://10723417016",
		["lucide-lamp-floor"] = "rbxassetid://10723417131",
		["lucide-lamp-wall-down"] = "rbxassetid://10723417240",
		["lucide-lamp-wall-up"] = "rbxassetid://10723417356",
		["lucide-landmark"] = "rbxassetid://10723417608",
		["lucide-languages"] = "rbxassetid://10723417703",
		["lucide-laptop"] = "rbxassetid://10723423881",
		["lucide-laptop-2"] = "rbxassetid://10723417797",
		["lucide-lasso"] = "rbxassetid://10723424235",
		["lucide-lasso-select"] = "rbxassetid://10723424058",
		["lucide-laugh"] = "rbxassetid://10723424372",
		["lucide-layers"] = "rbxassetid://10723424505",
		["lucide-layout"] = "rbxassetid://10723425376",
		["lucide-layout-dashboard"] = "rbxassetid://10723424646",
		["lucide-layout-grid"] = "rbxassetid://10723424838",
		["lucide-layout-list"] = "rbxassetid://10723424963",
		["lucide-layout-template"] = "rbxassetid://10723425187",
		["lucide-leaf"] = "rbxassetid://10723425539",
		["lucide-library"] = "rbxassetid://10723425615",
		["lucide-life-buoy"] = "rbxassetid://10723425685",
		["lucide-lightbulb"] = "rbxassetid://10723425852",
		["lucide-lightbulb-off"] = "rbxassetid://10723425762",
		["lucide-line-chart"] = "rbxassetid://10723426393",
		["lucide-link"] = "rbxassetid://10723426722",
		["lucide-link-2"] = "rbxassetid://10723426595",
		["lucide-link-2-off"] = "rbxassetid://10723426513",
		["lucide-list"] = "rbxassetid://10723433811",
		["lucide-list-checks"] = "rbxassetid://10734884548",
		["lucide-list-end"] = "rbxassetid://10723426886",
		["lucide-list-minus"] = "rbxassetid://10723426986",
		["lucide-list-music"] = "rbxassetid://10723427081",
		["lucide-list-ordered"] = "rbxassetid://10723427199",
		["lucide-list-plus"] = "rbxassetid://10723427334",
		["lucide-list-start"] = "rbxassetid://10723427494",
		["lucide-list-video"] = "rbxassetid://10723427619",
		["lucide-list-x"] = "rbxassetid://10723433655",
		["lucide-loader"] = "rbxassetid://10723434070",
		["lucide-loader-2"] = "rbxassetid://10723433935",
		["lucide-locate"] = "rbxassetid://10723434557",
		["lucide-locate-fixed"] = "rbxassetid://10723434236",
		["lucide-locate-off"] = "rbxassetid://10723434379",
		["lucide-lock"] = "rbxassetid://10723434711",
		["lucide-log-in"] = "rbxassetid://10723434830",
		["lucide-log-out"] = "rbxassetid://10723434906",
		["lucide-luggage"] = "rbxassetid://10723434993",
		["lucide-magnet"] = "rbxassetid://10723435069",
		["lucide-mail"] = "rbxassetid://10734885430",
		["lucide-mail-check"] = "rbxassetid://10723435182",
		["lucide-mail-minus"] = "rbxassetid://10723435261",
		["lucide-mail-open"] = "rbxassetid://10723435342",
		["lucide-mail-plus"] = "rbxassetid://10723435443",
		["lucide-mail-question"] = "rbxassetid://10723435515",
		["lucide-mail-search"] = "rbxassetid://10734884739",
		["lucide-mail-warning"] = "rbxassetid://10734885015",
		["lucide-mail-x"] = "rbxassetid://10734885247",
		["lucide-mails"] = "rbxassetid://10734885614",
		["lucide-map"] = "rbxassetid://10734886202",
		["lucide-map-pin"] = "rbxassetid://10734886004",
		["lucide-map-pin-off"] = "rbxassetid://10734885803",
		["lucide-maximize"] = "rbxassetid://10734886735",
		["lucide-maximize-2"] = "rbxassetid://10734886496",
		["lucide-medal"] = "rbxassetid://10734887072",
		["lucide-megaphone"] = "rbxassetid://10734887454",
		["lucide-megaphone-off"] = "rbxassetid://10734887311",
		["lucide-meh"] = "rbxassetid://10734887603",
		["lucide-menu"] = "rbxassetid://10734887784",
		["lucide-message-circle"] = "rbxassetid://10734888000",
		["lucide-message-square"] = "rbxassetid://10734888228",
		["lucide-mic"] = "rbxassetid://10734888864",
		["lucide-mic-2"] = "rbxassetid://10734888430",
		["lucide-mic-off"] = "rbxassetid://10734888646",
		["lucide-microscope"] = "rbxassetid://10734889106",
		["lucide-microwave"] = "rbxassetid://10734895076",
		["lucide-milestone"] = "rbxassetid://10734895310",
		["lucide-minimize"] = "rbxassetid://10734895698",
		["lucide-minimize-2"] = "rbxassetid://10734895530",
		["lucide-minus"] = "rbxassetid://10734896206",
		["lucide-minus-circle"] = "rbxassetid://10734895856",
		["lucide-minus-square"] = "rbxassetid://10734896029",
		["lucide-monitor"] = "rbxassetid://10734896881",
		["lucide-monitor-off"] = "rbxassetid://10734896360",
		["lucide-monitor-speaker"] = "rbxassetid://10734896512",
		["lucide-moon"] = "rbxassetid://10734897102",
		["lucide-more-horizontal"] = "rbxassetid://10734897250",
		["lucide-more-vertical"] = "rbxassetid://10734897387",
		["lucide-mountain"] = "rbxassetid://10734897956",
		["lucide-mountain-snow"] = "rbxassetid://10734897665",
		["lucide-mouse"] = "rbxassetid://10734898592",
		["lucide-mouse-pointer"] = "rbxassetid://10734898476",
		["lucide-mouse-pointer-2"] = "rbxassetid://10734898194",
		["lucide-mouse-pointer-click"] = "rbxassetid://10734898355",
		["lucide-move"] = "rbxassetid://10734900011",
		["lucide-move-3d"] = "rbxassetid://10734898756",
		["lucide-move-diagonal"] = "rbxassetid://10734899164",
		["lucide-move-diagonal-2"] = "rbxassetid://10734898934",
		["lucide-move-horizontal"] = "rbxassetid://10734899414",
		["lucide-move-vertical"] = "rbxassetid://10734899821",
		["lucide-music"] = "rbxassetid://10734905958",
		["lucide-music-2"] = "rbxassetid://10734900215",
		["lucide-music-3"] = "rbxassetid://10734905665",
		["lucide-music-4"] = "rbxassetid://10734905823",
		["lucide-navigation"] = "rbxassetid://10734906744",
		["lucide-navigation-2"] = "rbxassetid://10734906332",
		["lucide-navigation-2-off"] = "rbxassetid://10734906144",
		["lucide-navigation-off"] = "rbxassetid://10734906580",
		["lucide-network"] = "rbxassetid://10734906975",
		["lucide-newspaper"] = "rbxassetid://10734907168",
		["lucide-octagon"] = "rbxassetid://10734907361",
		["lucide-option"] = "rbxassetid://10734907649",
		["lucide-outdent"] = "rbxassetid://10734907933",
		["lucide-package"] = "rbxassetid://10734909540",
		["lucide-package-2"] = "rbxassetid://10734908151",
		["lucide-package-check"] = "rbxassetid://10734908384",
		["lucide-package-minus"] = "rbxassetid://10734908626",
		["lucide-package-open"] = "rbxassetid://10734908793",
		["lucide-package-plus"] = "rbxassetid://10734909016",
		["lucide-package-search"] = "rbxassetid://10734909196",
		["lucide-package-x"] = "rbxassetid://10734909375",
		["lucide-paint-bucket"] = "rbxassetid://10734909847",
		["lucide-paintbrush"] = "rbxassetid://10734910187",
		["lucide-paintbrush-2"] = "rbxassetid://10734910030",
		["lucide-palette"] = "rbxassetid://10734910430",
		["lucide-palmtree"] = "rbxassetid://10734910680",
		["lucide-paperclip"] = "rbxassetid://10734910927",
		["lucide-party-popper"] = "rbxassetid://10734918735",
		["lucide-pause"] = "rbxassetid://10734919336",
		["lucide-pause-circle"] = "rbxassetid://10735024209",
		["lucide-pause-octagon"] = "rbxassetid://10734919143",
		["lucide-pen-tool"] = "rbxassetid://10734919503",
		["lucide-pencil"] = "rbxassetid://10734919691",
		["lucide-percent"] = "rbxassetid://10734919919",
		["lucide-person-standing"] = "rbxassetid://10734920149",
		["lucide-phone"] = "rbxassetid://10734921524",
		["lucide-phone-call"] = "rbxassetid://10734920305",
		["lucide-phone-forwarded"] = "rbxassetid://10734920508",
		["lucide-phone-incoming"] = "rbxassetid://10734920694",
		["lucide-phone-missed"] = "rbxassetid://10734920845",
		["lucide-phone-off"] = "rbxassetid://10734921077",
		["lucide-phone-outgoing"] = "rbxassetid://10734921288",
		["lucide-pie-chart"] = "rbxassetid://10734921727",
		["lucide-piggy-bank"] = "rbxassetid://10734921935",
		["lucide-pin"] = "rbxassetid://10734922324",
		["lucide-pin-off"] = "rbxassetid://10734922180",
		["lucide-pipette"] = "rbxassetid://10734922497",
		["lucide-pizza"] = "rbxassetid://10734922774",
		["lucide-plane"] = "rbxassetid://10734922971",
		["lucide-play"] = "rbxassetid://10734923549",
		["lucide-play-circle"] = "rbxassetid://10734923214",
		["lucide-plus"] = "rbxassetid://10734924532",
		["lucide-plus-circle"] = "rbxassetid://10734923868",
		["lucide-plus-square"] = "rbxassetid://10734924219",
		["lucide-podcast"] = "rbxassetid://10734929553",
		["lucide-pointer"] = "rbxassetid://10734929723",
		["lucide-pound-sterling"] = "rbxassetid://10734929981",
		["lucide-power"] = "rbxassetid://10734930466",
		["lucide-power-off"] = "rbxassetid://10734930257",
		["lucide-printer"] = "rbxassetid://10734930632",
		["lucide-puzzle"] = "rbxassetid://10734930886",
		["lucide-quote"] = "rbxassetid://10734931234",
		["lucide-radio"] = "rbxassetid://10734931596",
		["lucide-radio-receiver"] = "rbxassetid://10734931402",
		["lucide-rectangle-horizontal"] = "rbxassetid://10734931777",
		["lucide-rectangle-vertical"] = "rbxassetid://10734932081",
		["lucide-recycle"] = "rbxassetid://10734932295",
		["lucide-redo"] = "rbxassetid://10734932822",
		["lucide-redo-2"] = "rbxassetid://10734932586",
		["lucide-refresh-ccw"] = "rbxassetid://10734933056",
		["lucide-refresh-cw"] = "rbxassetid://10734933222",
		["lucide-refrigerator"] = "rbxassetid://10734933465",
		["lucide-regex"] = "rbxassetid://10734933655",
		["lucide-repeat"] = "rbxassetid://10734933966",
		["lucide-repeat-1"] = "rbxassetid://10734933826",
		["lucide-reply"] = "rbxassetid://10734934252",
		["lucide-reply-all"] = "rbxassetid://10734934132",
		["lucide-rewind"] = "rbxassetid://10734934347",
		["lucide-rocket"] = "rbxassetid://10734934585",
		["lucide-rocking-chair"] = "rbxassetid://10734939942",
		["lucide-rotate-3d"] = "rbxassetid://10734940107",
		["lucide-rotate-ccw"] = "rbxassetid://10734940376",
		["lucide-rotate-cw"] = "rbxassetid://10734940654",
		["lucide-rss"] = "rbxassetid://10734940825",
		["lucide-ruler"] = "rbxassetid://10734941018",
		["lucide-russian-ruble"] = "rbxassetid://10734941199",
		["lucide-sailboat"] = "rbxassetid://10734941354",
		["lucide-save"] = "rbxassetid://10734941499",
		["lucide-scale"] = "rbxassetid://10734941912",
		["lucide-scale-3d"] = "rbxassetid://10734941739",
		["lucide-scaling"] = "rbxassetid://10734942072",
		["lucide-scan"] = "rbxassetid://10734942565",
		["lucide-scan-face"] = "rbxassetid://10734942198",
		["lucide-scan-line"] = "rbxassetid://10734942351",
		["lucide-scissors"] = "rbxassetid://10734942778",
		["lucide-screen-share"] = "rbxassetid://10734943193",
		["lucide-screen-share-off"] = "rbxassetid://10734942967",
		["lucide-scroll"] = "rbxassetid://10734943448",
		["lucide-search"] = "rbxassetid://10734943674",
		["lucide-send"] = "rbxassetid://10734943902",
		["lucide-separator-horizontal"] = "rbxassetid://10734944115",
		["lucide-separator-vertical"] = "rbxassetid://10734944326",
		["lucide-server"] = "rbxassetid://10734949856",
		["lucide-server-cog"] = "rbxassetid://10734944444",
		["lucide-server-crash"] = "rbxassetid://10734944554",
		["lucide-server-off"] = "rbxassetid://10734944668",
		["lucide-settings"] = "rbxassetid://10734950309",
		["lucide-settings-2"] = "rbxassetid://10734950020",
		["lucide-share"] = "rbxassetid://10734950813",
		["lucide-share-2"] = "rbxassetid://10734950553",
		["lucide-sheet"] = "rbxassetid://10734951038",
		["lucide-shield"] = "rbxassetid://10734951847",
		["lucide-shield-alert"] = "rbxassetid://10734951173",
		["lucide-shield-check"] = "rbxassetid://10734951367",
		["lucide-shield-close"] = "rbxassetid://10734951535",
		["lucide-shield-off"] = "rbxassetid://10734951684",
		["lucide-shirt"] = "rbxassetid://10734952036",
		["lucide-shopping-bag"] = "rbxassetid://10734952273",
		["lucide-shopping-cart"] = "rbxassetid://10734952479",
		["lucide-shovel"] = "rbxassetid://10734952773",
		["lucide-shower-head"] = "rbxassetid://10734952942",
		["lucide-shrink"] = "rbxassetid://10734953073",
		["lucide-shrub"] = "rbxassetid://10734953241",
		["lucide-shuffle"] = "rbxassetid://10734953451",
		["lucide-sidebar"] = "rbxassetid://10734954301",
		["lucide-sidebar-close"] = "rbxassetid://10734953715",
		["lucide-sidebar-open"] = "rbxassetid://10734954000",
		["lucide-sigma"] = "rbxassetid://10734954538",
		["lucide-signal"] = "rbxassetid://10734961133",
		["lucide-signal-high"] = "rbxassetid://10734954807",
		["lucide-signal-low"] = "rbxassetid://10734955080",
		["lucide-signal-medium"] = "rbxassetid://10734955336",
		["lucide-signal-zero"] = "rbxassetid://10734960878",
		["lucide-siren"] = "rbxassetid://10734961284",
		["lucide-skip-back"] = "rbxassetid://10734961526",
		["lucide-skip-forward"] = "rbxassetid://10734961809",
		["lucide-skull"] = "rbxassetid://10734962068",
		["lucide-slack"] = "rbxassetid://10734962339",
		["lucide-slash"] = "rbxassetid://10734962600",
		["lucide-slice"] = "rbxassetid://10734963024",
		["lucide-sliders"] = "rbxassetid://10734963400",
		["lucide-sliders-horizontal"] = "rbxassetid://10734963191",
		["lucide-smartphone"] = "rbxassetid://10734963940",
		["lucide-smartphone-charging"] = "rbxassetid://10734963671",
		["lucide-smile"] = "rbxassetid://10734964441",
		["lucide-smile-plus"] = "rbxassetid://10734964188",
		["lucide-snowflake"] = "rbxassetid://10734964600",
		["lucide-sofa"] = "rbxassetid://10734964852",
		["lucide-sort-asc"] = "rbxassetid://10734965115",
		["lucide-sort-desc"] = "rbxassetid://10734965287",
		["lucide-speaker"] = "rbxassetid://10734965419",
		["lucide-sprout"] = "rbxassetid://10734965572",
		["lucide-square"] = "rbxassetid://10734965702",
		["lucide-star"] = "rbxassetid://10734966248",
		["lucide-star-half"] = "rbxassetid://10734965897",
		["lucide-star-off"] = "rbxassetid://10734966097",
		["lucide-stethoscope"] = "rbxassetid://10734966384",
		["lucide-sticker"] = "rbxassetid://10734972234",
		["lucide-sticky-note"] = "rbxassetid://10734972463",
		["lucide-stop-circle"] = "rbxassetid://10734972621",
		["lucide-stretch-horizontal"] = "rbxassetid://10734972862",
		["lucide-stretch-vertical"] = "rbxassetid://10734973130",
		["lucide-strikethrough"] = "rbxassetid://10734973290",
		["lucide-subscript"] = "rbxassetid://10734973457",
		["lucide-sun"] = "rbxassetid://10734974297",
		["lucide-sun-dim"] = "rbxassetid://10734973645",
		["lucide-sun-medium"] = "rbxassetid://10734973778",
		["lucide-sun-moon"] = "rbxassetid://10734973999",
		["lucide-sun-snow"] = "rbxassetid://10734974130",
		["lucide-sunrise"] = "rbxassetid://10734974522",
		["lucide-sunset"] = "rbxassetid://10734974689",
		["lucide-superscript"] = "rbxassetid://10734974850",
		["lucide-swiss-franc"] = "rbxassetid://10734975024",
		["lucide-switch-camera"] = "rbxassetid://10734975214",
		["lucide-sword"] = "rbxassetid://10734975486",
		["lucide-swords"] = "rbxassetid://10734975692",
		["lucide-syringe"] = "rbxassetid://10734975932",
		["lucide-table"] = "rbxassetid://10734976230",
		["lucide-table-2"] = "rbxassetid://10734976097",
		["lucide-tablet"] = "rbxassetid://10734976394",
		["lucide-tag"] = "rbxassetid://10734976528",
		["lucide-tags"] = "rbxassetid://10734976739",
		["lucide-target"] = "rbxassetid://10734977012",
		["lucide-tent"] = "rbxassetid://10734981750",
		["lucide-terminal"] = "rbxassetid://10734982144",
		["lucide-terminal-square"] = "rbxassetid://10734981995",
		["lucide-text-cursor"] = "rbxassetid://10734982395",
		["lucide-text-cursor-input"] = "rbxassetid://10734982297",
		["lucide-thermometer"] = "rbxassetid://10734983134",
		["lucide-thermometer-snowflake"] = "rbxassetid://10734982571",
		["lucide-thermometer-sun"] = "rbxassetid://10734982771",
		["lucide-thumbs-down"] = "rbxassetid://10734983359",
		["lucide-thumbs-up"] = "rbxassetid://10734983629",
		["lucide-ticket"] = "rbxassetid://10734983868",
		["lucide-timer"] = "rbxassetid://10734984606",
		["lucide-timer-off"] = "rbxassetid://10734984138",
		["lucide-timer-reset"] = "rbxassetid://10734984355",
		["lucide-toggle-left"] = "rbxassetid://10734984834",
		["lucide-toggle-right"] = "rbxassetid://10734985040",
		["lucide-tornado"] = "rbxassetid://10734985247",
		["lucide-toy-brick"] = "rbxassetid://10747361919",
		["lucide-train"] = "rbxassetid://10747362105",
		["lucide-trash"] = "rbxassetid://10747362393",
		["lucide-trash-2"] = "rbxassetid://10747362241",
		["lucide-tree-deciduous"] = "rbxassetid://10747362534",
		["lucide-tree-pine"] = "rbxassetid://10747362748",
		["lucide-trees"] = "rbxassetid://10747363016",
		["lucide-trending-down"] = "rbxassetid://10747363205",
		["lucide-trending-up"] = "rbxassetid://10747363465",
		["lucide-triangle"] = "rbxassetid://10747363621",
		["lucide-trophy"] = "rbxassetid://10747363809",
		["lucide-truck"] = "rbxassetid://10747364031",
		["lucide-tv"] = "rbxassetid://10747364593",
		["lucide-tv-2"] = "rbxassetid://10747364302",
		["lucide-type"] = "rbxassetid://10747364761",
		["lucide-umbrella"] = "rbxassetid://10747364971",
		["lucide-underline"] = "rbxassetid://10747365191",
		["lucide-undo"] = "rbxassetid://10747365484",
		["lucide-undo-2"] = "rbxassetid://10747365359",
		["lucide-unlink"] = "rbxassetid://10747365771",
		["lucide-unlink-2"] = "rbxassetid://10747397871",
		["lucide-unlock"] = "rbxassetid://10747366027",
		["lucide-upload"] = "rbxassetid://10747366434",
		["lucide-upload-cloud"] = "rbxassetid://10747366266",
		["lucide-usb"] = "rbxassetid://10747366606",
		["lucide-user"] = "rbxassetid://10747373176",
		["lucide-user-check"] = "rbxassetid://10747371901",
		["lucide-user-cog"] = "rbxassetid://10747372167",
		["lucide-user-minus"] = "rbxassetid://10747372346",
		["lucide-user-plus"] = "rbxassetid://10747372702",
		["lucide-user-x"] = "rbxassetid://10747372992",
		["lucide-users"] = "rbxassetid://10747373426",
		["lucide-utensils"] = "rbxassetid://10747373821",
		["lucide-utensils-crossed"] = "rbxassetid://10747373629",
		["lucide-venetian-mask"] = "rbxassetid://10747374003",
		["lucide-verified"] = "rbxassetid://10747374131",
		["lucide-vibrate"] = "rbxassetid://10747374489",
		["lucide-vibrate-off"] = "rbxassetid://10747374269",
		["lucide-video"] = "rbxassetid://10747374938",
		["lucide-video-off"] = "rbxassetid://10747374721",
		["lucide-view"] = "rbxassetid://10747375132",
		["lucide-voicemail"] = "rbxassetid://10747375281",
		["lucide-volume"] = "rbxassetid://10747376008",
		["lucide-volume-1"] = "rbxassetid://10747375450",
		["lucide-volume-2"] = "rbxassetid://10747375679",
		["lucide-volume-x"] = "rbxassetid://10747375880",
		["lucide-wallet"] = "rbxassetid://10747376205",
		["lucide-wand"] = "rbxassetid://10747376565",
		["lucide-wand-2"] = "rbxassetid://10747376349",
		["lucide-watch"] = "rbxassetid://10747376722",
		["lucide-waves"] = "rbxassetid://10747376931",
		["lucide-webcam"] = "rbxassetid://10747381992",
		["lucide-wifi"] = "rbxassetid://10747382504",
		["lucide-wifi-off"] = "rbxassetid://10747382268",
		["lucide-wind"] = "rbxassetid://10747382750",
		["lucide-wrap-text"] = "rbxassetid://10747383065",
		["lucide-wrench"] = "rbxassetid://10747383470",
		["lucide-x"] = "rbxassetid://10747384394",
		["lucide-x-circle"] = "rbxassetid://10747383819",
		["lucide-x-octagon"] = "rbxassetid://10747384037",
		["lucide-x-square"] = "rbxassetid://10747384217",
		["lucide-zoom-in"] = "rbxassetid://10747384552",
		["lucide-zoom-out"] = "rbxassetid://10747384679",
	},
};



-- File Manager --
do

	local SetBlock = function(element , type , value)
		if type == "Keybind" then
			element:SetValue(value);
		elseif type == "Toggle" then
			element:SetValue(value);
		elseif type == "Dropdown" then
			element:SetDefault(value);
		elseif type == "Slider" then
			element:SetValue(value);
		elseif type == "TextBox" then
			element:SetValue(value);
		elseif type == "ColorPicker" then
			element:SetValue(Color3.fromRGB(value[1],value[2],value[3]));
		end;
	end;

	local ParserObject = function(model, cfg)
		for i,v in next , cfg do
			local element = model:GetElementFromKey(i);

			local Type = string.split(i,'_')[1];

			if element.Type == Type then
				SetBlock(element.API,element.Type,v.Value)
			else
				warn("Type mismatch:","["..element.Type.."]","["..Type.."]")
			end;
		end;
	end;

	local Parser = function(config , window,VERSION : string)
		local WinCFG = window:GetConfigs();

		if WinCFG.VERSION ~= VERSION then
			warn("VERSION mismatch [Window: "..tostring(WinCFG.VERSION)..", File: "..tostring(VERSION).."]");
			return false , "VERSION mismatch [Window: "..tostring(WinCFG.VERSION)..", File: "..tostring(VERSION).."]";
		end;

		for Tab,Value in next , config do
			local WindowTab : Tab = window:GetTabFromKey(tostring(Tab));

			if WindowTab then
				local Left = Value.Left;
				local Right = Value.Right;
				local Sections = Value.Sections;

				ParserObject(WindowTab.Left,Left);

				ParserObject(WindowTab.Right,Right);

				for i,v in next , Sections do
					local Section = WindowTab:GetSectionFromKey(i);

					if Section then
						ParserObject(Section,v);
					else
						warn('Section not found +1',i)
					end;
				end;
			else
				warn('Tab not found +1');
			end;
		end;

		return true;
	end;

	function Airflow.FileManager:WriteConfig(Window,path : string)
		local config = Window:GetConfigs();
		local mem = game:GetService('HttpService'):JSONEncode(config);

		if writefile then
			writefile(path,mem);
		end;

		return mem;
	end;

	function Airflow.FileManager:GetConfig(Window)
		local config = Window:GetConfigs();
		local mem = game:GetService('HttpService'):JSONEncode(config);

		return mem;
	end;

	function Airflow.FileManager:LoadConfig(Window,path : string,VERSION : string)
		local content = readfile(path);
		local Code = game:GetService('HttpService'):JSONDecode(content);

		return Parser(Code,Window,VERSION or "1.0");
	end;

	function Airflow.FileManager:LoadConfigFromString(Window,str : string,VERSION : string)
		local Code = game:GetService('HttpService'):JSONDecode(str);

		return Parser(Code,Window,VERSION or "1.0");
	end;

	function Airflow.FileManager:GetVersion(path : string)
		local Code = game:GetService('HttpService'):JSONDecode(readfile(path));

		if Code.VERSION then
			return Code.VERSION;
		end;
	end;
end;

function Airflow:LoadAssets() : nil
	for i,v in next , Airflow.Lucide do
		game:GetService('ContentProvider'):Preload(v);
	end;
end;

function Airflow:IsMobile() : boolean
	return UserInputService.TouchEnabled;	
end;

function Airflow:RandomString() : string
	return string.char(math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102),math.random(64,102));	
end;

function Airflow:IsMouseOverFrame(Frame) : boolean
	local AbsPos, AbsSize = Frame.AbsolutePosition, Frame.AbsoluteSize;

	if Mouse.X >= AbsPos.X and Mouse.X <= AbsPos.X + AbsSize.X and Mouse.Y >= AbsPos.Y and Mouse.Y <= AbsPos.Y + AbsSize.Y then
		return true;
	end;
end;

function Airflow:GetCalculatePosition(planePos: number, planeNormal: number, rayOrigin: number, rayDirection: number) : number
	local n = planeNormal;
	local d = rayDirection;
	local v = rayOrigin - planePos;

	local num = (n.x * v.x) + (n.y * v.y) + (n.z * v.z);
	local den = (n.x * d.x) + (n.y * d.y) + (n.z * d.z);
	local a = -num / den;

	return rayOrigin + (a * rayDirection);
end;

-- Lightweight UI: omit the old 3D blur and its per-frame tween loop.
function Airflow:Blur(element)
    return nil
end;

function Airflow:GetIcon(name : string) : string
	local aliases={sparkles="wand-2",zap="target",route="git-branch"}
    local key=aliases[tostring(name)] or tostring(name)
    return Airflow.Lucide['lucide-'..key] or Airflow.Lucide[key] or Airflow.Lucide['lucide-circle'];
end;

function Airflow:SetIcon(name : string, value : string) : nil
	Airflow.Lucide[name] = value;
end;

function Airflow:Rounding(num, numDecimalPlaces) : number
	local mult = 10 ^ (numDecimalPlaces or 0);
	return math.floor(num * mult + 0.5) / mult;
end;

function Airflow:CreateAnimation(Instance: Instance , Time: number , Style : Enum.EasingStyle , Property : {[string] : any}) : Tween
	local Tween = TweenService:Create(Instance,TweenInfo.new(Time or 1 , Style or Enum.EasingStyle.Quint),Property);

	Tween:Play();

	return Tween;
end;

function Airflow:NewInput(frame : Frame , Callback : () -> ()) : TextButton
	local Button = Instance.new('TextButton',frame);

	Button.ZIndex = frame.ZIndex + 10;
	Button.Size = UDim2.fromScale(1,1);
	Button.BackgroundTransparency = 1;
	Button.TextTransparency = 1;

	if Callback then
		__sniperHubConnect(Button.MouseButton1Click,Callback);
	end;

	return Button;
end;

function Airflow:Hover(element : Frame)
	local Original = Color3.fromRGB(91, 91, 91);
	local Hover = Color3.fromRGB(144, 144, 144);

	__sniperHubConnect(element.MouseEnter,function()
		Airflow:CreateAnimation(element,0.35,nil,{
			BackgroundColor3 = Hover
		})
	end)

	__sniperHubConnect(element.MouseLeave,function()
		Airflow:CreateAnimation(element,0.35,nil,{
			BackgroundColor3 = Original
		})
	end)
end;

-- Color Picker --
do
	local ColorPicker = Instance.new("Frame")
	local UICorner = Instance.new("UICorner")
	local UIStroke = Instance.new("UIStroke")
	local ColorPick = Instance.new("ImageLabel")
	local UICorner_2 = Instance.new("UICorner")
	local mouse = Instance.new("ImageLabel")
	local ColorSelect = Instance.new("Frame")
	local UIGradient = Instance.new("UIGradient")
	local UICorner_3 = Instance.new("UICorner")
	local move = Instance.new("Frame")
	local left = Instance.new("Frame")
	local right = Instance.new("Frame")
	local Copy = Instance.new("Frame")
	local UICorner_4 = Instance.new("UICorner")
	local Text = Instance.new("TextLabel")
	local Paste = Instance.new("Frame")
	local UICorner_5 = Instance.new("UICorner")
	local Text_2 = Instance.new("TextLabel")

	ColorPicker.Name = Airflow:RandomString()
	ColorPicker.Parent = Airflow.ScreenGui;
	ColorPicker.AnchorPoint = Vector2.new(0.5, 0.5)
	ColorPicker.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
	ColorPicker.BackgroundTransparency = 0.89
	ColorPicker.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ColorPicker.BorderSizePixel = 0
	ColorPicker.ClipsDescendants = true
	ColorPicker.Position = UDim2.new(0.845068753, 0, 0.606334031, 0)
	ColorPicker.Size = UDim2.new(0.100000001, 100, 0.100000001, 100)
	ColorPicker.SizeConstraint = Enum.SizeConstraint.RelativeYY
	ColorPicker.ZIndex = 105;
	ColorPicker.Visible = false;
	ColorPicker.Active = true;

	__sniperHubConnect(ColorPicker:GetPropertyChangedSignal('BackgroundTransparency'),function()
		if ColorPicker.BackgroundTransparency <= 0.9 then
			ColorPicker.Visible = true;
		else
			ColorPicker.Visible = false;
		end;
	end)

	Airflow.Features.ColorPickerRoot = ColorPicker;

	UICorner.CornerRadius = UDim.new(0, 5)
	UICorner.Parent = ColorPicker

	UIStroke.Transparency = 1
	UIStroke.Color = Color3.fromRGB(83, 83, 83)
	UIStroke.Parent = ColorPicker

	ColorPick.Name = Airflow:RandomString()
	ColorPick.Parent = ColorPicker
	ColorPick.BackgroundColor3 = Color3.fromRGB(255, 0, 4)
	ColorPick.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ColorPick.BorderSizePixel = 0
	ColorPick.Position = UDim2.new(0, 10, 0, 10)
	ColorPick.Size = UDim2.new(0.75, 0, 0.75, 0)
	ColorPick.ZIndex = 107
	ColorPick.Image = "rbxassetid://4155801252"
	ColorPick.ImageTransparency = 1;
	ColorPick.BackgroundTransparency = 1;

	UICorner_2.CornerRadius = UDim.new(0, 3)
	UICorner_2.Parent = ColorPick

	mouse.Name = Airflow:RandomString()
	mouse.Parent = ColorPick
	mouse.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	mouse.BackgroundTransparency = 1.000
	mouse.BorderColor3 = Color3.fromRGB(0, 0, 0)
	mouse.BorderSizePixel = 0
	mouse.Position = UDim2.new(0, 15, 0, 15)
	mouse.Size = UDim2.new(0, 15, 0, 15)
	mouse.ZIndex = 107
	mouse.Image = "http://www.roblox.com/asset/?id=4805639000"
	mouse.ImageTransparency = 1;
	mouse.AnchorPoint = Vector2.new(0.5,0.5);

	ColorSelect.Name = Airflow:RandomString()
	ColorSelect.Parent = ColorPicker
	ColorSelect.AnchorPoint = Vector2.new(1, 0)
	ColorSelect.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ColorSelect.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ColorSelect.BorderSizePixel = 0
	ColorSelect.Position = UDim2.new(1, -10, 0, 10)
	ColorSelect.Size = UDim2.new(0.100000001, -3, 0.75, 0)
	ColorSelect.SizeConstraint = Enum.SizeConstraint.RelativeYY
	ColorSelect.ZIndex = 107
	ColorSelect.BackgroundTransparency = 1;

	UIGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)), ColorSequenceKeypoint.new(0.10, Color3.fromRGB(255, 153, 0)), ColorSequenceKeypoint.new(0.20, Color3.fromRGB(203, 255, 0)), ColorSequenceKeypoint.new(0.30, Color3.fromRGB(50, 255, 0)), ColorSequenceKeypoint.new(0.40, Color3.fromRGB(0, 255, 102)), ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)), ColorSequenceKeypoint.new(0.60, Color3.fromRGB(0, 101, 255)), ColorSequenceKeypoint.new(0.70, Color3.fromRGB(50, 0, 255)), ColorSequenceKeypoint.new(0.80, Color3.fromRGB(204, 0, 255)), ColorSequenceKeypoint.new(0.90, Color3.fromRGB(255, 0, 153)), ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0))}
	UIGradient.Rotation = 90
	UIGradient.Parent = ColorSelect

	UICorner_3.CornerRadius = UDim.new(0, 3)
	UICorner_3.Parent = ColorSelect

	move.Name = Airflow:RandomString()
	move.Parent = ColorSelect
	move.AnchorPoint = Vector2.new(0.5, 0)
	move.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	move.BackgroundTransparency = 1.000
	move.BorderColor3 = Color3.fromRGB(0, 0, 0)
	move.BorderSizePixel = 0
	move.Position = UDim2.new(0.5, 0, 0, 15)
	move.Size = UDim2.new(1, 8, 0, 2)
	move.ZIndex = 108

	left.Name = Airflow:RandomString()
	left.Parent = move
	left.AnchorPoint = Vector2.new(0, 0.5)
	left.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	left.BorderColor3 = Color3.fromRGB(0, 0, 0)
	left.BorderSizePixel = 0
	left.Position = UDim2.new(0, 0, 0.5, 0)
	left.Size = UDim2.new(0, 7, 1, 0)
	left.ZIndex = 109
	left.BackgroundTransparency = 1;

	right.Name = Airflow:RandomString()
	right.Parent = move
	right.AnchorPoint = Vector2.new(1, 0.5)
	right.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	right.BorderColor3 = Color3.fromRGB(0, 0, 0)
	right.BorderSizePixel = 0
	right.Position = UDim2.new(1, 0, 0.5, 0)
	right.Size = UDim2.new(0, 7, 1, 0)
	right.ZIndex = 109
	right.BackgroundTransparency = 1

	Copy.Name = Airflow:RandomString()
	Copy.Parent = ColorPicker
	Copy.AnchorPoint = Vector2.new(0, 1)
	Copy.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
	Copy.BackgroundTransparency = 0.800
	Copy.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Copy.BorderSizePixel = 0
	Copy.ClipsDescendants = true
	Copy.Position = UDim2.new(0, 10, 1, -5)
	Copy.Size = UDim2.new(0.5, -12, 0, 22)
	Copy.ZIndex = 300

	UICorner_4.CornerRadius = UDim.new(0, 4)
	UICorner_4.Parent = Copy

	Text.Name = Airflow:RandomString()
	Text.Parent = Copy
	Text.AnchorPoint = Vector2.new(0.5, 0.5)
	Text.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Text.BackgroundTransparency = 1.000
	Text.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Text.BorderSizePixel = 0
	Text.Position = UDim2.new(0.5, 0, 0.5, 0)
	Text.Size = UDim2.new(1, -20, 0, 20)
	Text.ZIndex = 300
	Text.Font = Enum.Font.GothamMedium
	Text.Text = "Copy"
	Text.TextColor3 = Color3.fromRGB(255, 255, 255)
	Text.TextSize = 14.000
	Text.TextWrapped = true
	Text.TextTransparency = 1;

	Paste.Name = Airflow:RandomString()
	Paste.Parent = ColorPicker
	Paste.AnchorPoint = Vector2.new(1, 1)
	Paste.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
	Paste.BackgroundTransparency = 0.800
	Paste.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Paste.BorderSizePixel = 0
	Paste.ClipsDescendants = true
	Paste.Position = UDim2.new(1, -10, 1, -5)
	Paste.Size = UDim2.new(0.5, -12, 0, 22)
	Paste.ZIndex = 300

	UICorner_5.CornerRadius = UDim.new(0, 4)
	UICorner_5.Parent = Paste

	Text_2.Name = Airflow:RandomString()
	Text_2.Parent = Paste
	Text_2.AnchorPoint = Vector2.new(0.5, 0.5)
	Text_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Text_2.BackgroundTransparency = 1.000
	Text_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Text_2.BorderSizePixel = 0
	Text_2.Position = UDim2.new(0.5, 0, 0.5, 0)
	Text_2.Size = UDim2.new(1, -20, 0, 20)
	Text_2.ZIndex = 300
	Text_2.Font = Enum.Font.GothamMedium
	Text_2.Text = "Paste"
	Text_2.TextColor3 = Color3.fromRGB(255, 255, 255)
	Text_2.TextSize = 14.000
	Text_2.TextWrapped = true
	Text_2.TextTransparency = 1;

	Airflow.Features.ColorPickerToggle = false;
	Airflow.Features.ColorDefault = Color3.fromRGB(255,255,255);
	Airflow.Features.CopyColor =Airflow.Features.ColorDefault;
	Airflow.Features.Callback = nil;

	Airflow:Hover(Copy);
	Airflow:Hover(Paste);

	Airflow:NewInput(Copy,function()
		Airflow.Features.CopyColor =Airflow.Features.ColorDefault;
	end);

	Airflow:NewInput(Paste,function()
		local H,S,V = Airflow.Features.CopyColor:ToHSV();

		Airflow.Features.ColorDefault = Airflow.Features.CopyColor;

		Airflow:CreateAnimation(ColorPick,0.5,nil,{
			BackgroundColor3 = Color3.fromHSV(H,1,1);
		})

		Airflow:CreateAnimation(mouse,0.5,nil,{
			Position = UDim2.new(S, 0,1 - V, 0)
		})

		Airflow:CreateAnimation(move,0.5,nil,{
			Position = UDim2.new(0.5,0,H,0)
		})

		if Airflow.Features.Callback then
			task.spawn(Airflow.Features.Callback,Airflow.Features.ColorDefault)	
		end;
	end);

	local OldCode = 0;
	local CodeH,CodeV = 1, 1;
	local IsPressM1 = false;

	do
		__sniperHubConnect(ColorPicker.InputBegan,function(Input)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
				IsPressM1 = true;
			end;
		end)

		__sniperHubConnect(ColorPicker.InputEnded,function(Input)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
				IsPressM1 = false;
			end;
		end)

		__sniperHubConnect(UserInputService.InputBegan,function(Input)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
				if not Airflow:IsMouseOverFrame(ColorPicker) then
					Airflow.Features:OnColorPicker(false)
				end;
			end;
		end)

		__sniperHubConnect(ColorSelect.InputBegan,function(Input)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
				IsPressM1 = true;

				while (UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or IsPressM1) do task.wait()
					local ColorY = ColorSelect.AbsolutePosition.Y
					local ColorYM = ColorY + ColorSelect.AbsoluteSize.Y;
					local Value = math.clamp(Mouse.Y, ColorY, ColorYM)
					local Code = ((Value - ColorY) / (ColorYM - ColorY));

					Airflow.Features.ColorDefault = Color3.fromHSV(Code, CodeH, CodeV);

					if Airflow.Features.Callback then
						task.spawn(Airflow.Features.Callback,Airflow.Features.ColorDefault)	
					end;

					Airflow:CreateAnimation(move,0.5,nil,{
						Position = UDim2.new(0.5,0,Code,0)
					})

					Airflow:CreateAnimation(ColorPick,0.5,nil,{
						BackgroundColor3 = Color3.fromHSV(Code, 1, 1)
					});

					if Code > OldCode then
						Airflow:CreateAnimation(left,0.2,nil,{
							Rotation = 45
						})

						Airflow:CreateAnimation(right,0.2,nil,{
							Rotation = -45
						})
					elseif Code < OldCode then
						Airflow:CreateAnimation(left,0.2,nil,{
							Rotation = -45
						})

						Airflow:CreateAnimation(right,0.2,nil,{
							Rotation = 45
						})
					else
						Airflow:CreateAnimation(left,0.2,nil,{
							Rotation = 0
						})

						Airflow:CreateAnimation(right,0.2,nil,{
							Rotation = 0
						})
					end;

					OldCode = Code;
				end;

				Airflow:CreateAnimation(left,0.5,nil,{
					Rotation = 0
				})

				Airflow:CreateAnimation(right,0.5,nil,{
					Rotation = 0
				})
			end;
		end);

		__sniperHubConnect(ColorPick.InputBegan,function(Input)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
				IsPressM1 = true;

				while (UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or IsPressM1) do task.wait();
					local PosX = ColorPick.AbsolutePosition.X
					local ScaleX = PosX + ColorPick.AbsoluteSize.X
					local Value, PosY = math.clamp(Mouse.X, PosX, ScaleX), ColorPick.AbsolutePosition.Y
					local ScaleY = PosY + ColorPick.AbsoluteSize.Y
					local Vals = math.clamp(Mouse.Y, PosY, ScaleY)

					CodeH = (Value - PosX) / (ScaleX - PosX);
					CodeV = (1 - ((Vals - PosY) / (ScaleY - PosY)));

					Airflow.Features.ColorDefault = Color3.fromHSV(OldCode, CodeH, CodeV);

					if Airflow.Features.Callback then
						task.spawn(Airflow.Features.Callback,Airflow.Features.ColorDefault)	
					end;

					Airflow:CreateAnimation(mouse,0.2,nil,{
						Position = UDim2.new(CodeH, 0, 1 - CodeV, 0)
					})
				end
			end
		end)
	end;

	function Airflow.Features:SetColor(Color : Color3)
		local H , S , V = Color:ToHSV();
		Airflow.Features.ColorDefault = Color;

		OldCode = H;
		CodeH = S;
		CodeV = V;
	end;

	function Airflow.Features:SetPosition(Position : UDim2)
		Airflow:CreateAnimation(ColorPicker,0.5,nil,{
			Position = Position
		})
	end;

	function Airflow.Features:OnColorPicker(Value : boolean)
		Airflow.Features.ColorPickerToggle = Value;

		if Value then
			local H , S , V = Airflow.Features.ColorDefault:ToHSV();

			Airflow:CreateAnimation(ColorPicker,0.5,nil,{
				BackgroundTransparency = 0.2,
				Size = UDim2.new(0.100000001, 100, 0.100000001, 100),
			})

			Airflow:CreateAnimation(UIStroke,0.5,nil,{
				Transparency = 0.570
			})

			Airflow:CreateAnimation(ColorPick,0.75,nil,{
				ImageTransparency = 0;
				BackgroundTransparency = 0;
				BackgroundColor3 = Color3.fromHSV(H,1,1);
			})

			Airflow:CreateAnimation(mouse,0.5,nil,{
				ImageTransparency = 0;
				Position = UDim2.new(S, 0,1 - V, 0)
			})

			Airflow:CreateAnimation(ColorSelect,0.5,nil,{
				BackgroundTransparency = 0;
			})

			Airflow:CreateAnimation(move,0.5,nil,{
				Position = UDim2.new(0.5,0,H,0)
			})

			Airflow:CreateAnimation(ColorSelect,0.5,nil,{
				BackgroundTransparency = 0;
			})

			Airflow:CreateAnimation(left,0.5,nil,{
				BackgroundTransparency = 0;
			})

			Airflow:CreateAnimation(right,0.5,nil,{
				BackgroundTransparency = 0;
			})

			Airflow:CreateAnimation(Copy,0.5,nil,{
				BackgroundTransparency = 0.8;
			})

			Airflow:CreateAnimation(Paste,0.5,nil,{
				BackgroundTransparency = 0.8;
			})

			Airflow:CreateAnimation(Paste,0.5,nil,{
				BackgroundTransparency = 0.8;
			})

			Airflow:CreateAnimation(Text,0.5,nil,{
				TextTransparency = 0;
			})

			Airflow:CreateAnimation(Text_2,0.5,nil,{
				TextTransparency = 0;
			})
		else
			Airflow.Features.Callback = nil;

			Airflow:CreateAnimation(move,0.5,nil,{
				Position = UDim2.new(0.5,0,0,0)
			})

			Airflow:CreateAnimation(ColorPicker,0.5,nil,{
				BackgroundTransparency = 1,
				Size = UDim2.new(0.100000001 , 85, 0.100000001, 85)
			})

			Airflow:CreateAnimation(UIStroke,0.5,nil,{
				Transparency = 1
			})

			Airflow:CreateAnimation(ColorPick,0.5,nil,{
				ImageTransparency = 1;
				BackgroundTransparency = 1;
				BackgroundColor3 = Color3.fromRGB(0,0,0)
			})

			Airflow:CreateAnimation(mouse,0.5,nil,{
				ImageTransparency = 1;
				Position = UDim2.new(0,0,0,0)
			})

			Airflow:CreateAnimation(ColorSelect,0.5,nil,{
				BackgroundTransparency = 1;
			})

			Airflow:CreateAnimation(ColorSelect,0.5,nil,{
				BackgroundTransparency = 1;
			})

			Airflow:CreateAnimation(left,0.5,nil,{
				BackgroundTransparency = 1;
			})

			Airflow:CreateAnimation(right,0.5,nil,{
				BackgroundTransparency = 1;
			})

			Airflow:CreateAnimation(Copy,0.5,nil,{
				BackgroundTransparency = 1;
			})

			Airflow:CreateAnimation(Paste,0.5,nil,{
				BackgroundTransparency = 1;
			})

			Airflow:CreateAnimation(Paste,0.5,nil,{
				BackgroundTransparency = 1;
			})

			Airflow:CreateAnimation(Text,0.5,nil,{
				TextTransparency = 1;
			})

			Airflow:CreateAnimation(Text_2,0.5,nil,{
				TextTransparency = 1;
			})
		end;
	end;

	Airflow.Features:OnColorPicker(false)
end;

function Airflow:Elements(element : Frame,OnChange : BindableEvent , windowConfig: {[string]: any}) : Elements
	local elements = {};
	local delayTick = 0.05;
	local ElementConfigs = {};
	local ElementId = 1;
	local ElementIDs = {};

	function elements:AddLabel(name)
		local LabelFrame = Instance.new("TextLabel")
		local ID = ElementId;

		LabelFrame.Name = Airflow:RandomString()
		LabelFrame.Parent = element
		LabelFrame.AnchorPoint = Vector2.new(0, 0.5)
		LabelFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		LabelFrame.BackgroundTransparency = 1.000
		LabelFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LabelFrame.BorderSizePixel = 0
		LabelFrame.Position = UDim2.new(0, 30, 0.5, 0)
		LabelFrame.Size = UDim2.new(1, -10, 0, 17)
		LabelFrame.ZIndex = 7
		LabelFrame.Font = Enum.Font.GothamMedium
		LabelFrame.Text = name
		LabelFrame.TextColor3 = Color3.fromRGB(255, 255, 255)
		LabelFrame.TextSize = 13.000
		LabelFrame.TextWrapped = true
		LabelFrame.TextXAlignment = Enum.TextXAlignment.Left
		LabelFrame.TextTransparency = 1;

		if OnChange:GetAttribute('Value') then
			task.delay(0.3,Airflow.CreateAnimation,Airflow,LabelFrame,0.5,nil,{
				TextTransparency = 0;
			})
		end;

		local VisibleAnimation = function(value)
			if value then
				task.wait(delayTick);

				Airflow:CreateAnimation(LabelFrame,1.2,nil,{
					TextTransparency = 0;
				})
			else
				Airflow:CreateAnimation(LabelFrame,0.5,nil,{
					TextTransparency = 1;
				})
			end
		end;

		__sniperHubConnect(LabelFrame:GetPropertyChangedSignal('TextTransparency'),function()
			if LabelFrame.TextTransparency >= 0.9 then
				LabelFrame.Visible = false;
			else
				LabelFrame.Visible = true;
			end;
		end);

		ElementId += 1;

		local tableback = {
			Edit = function(self , Value)
				LabelFrame.Text = Value				
			end,
			Visible = function(self , Value)
				LabelFrame.Visible = Value	
			end,
			Destroy = function(self)
				LabelFrame:Destroy();		
			end,
			ID = ID,
			Signal = __sniperHubConnect(OnChange.Event,VisibleAnimation)
		};

		ElementIDs[ID] = {
			Name = name,
			ID = ID,
			Type = "Label",
			API = tableback,
		};

		return tableback;
	end;

	function elements:AddButton(config)
		config = config or {};
		config.Name = config.Name or "Button";
		config.Callback = config.Callback or function() end;

		local ID = ElementId;
		local ButtonFrame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local PText = Instance.new("TextLabel")

		ButtonFrame.Name = Airflow:RandomString()
		ButtonFrame.Parent = element
		ButtonFrame.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
		ButtonFrame.BackgroundTransparency = 1
		ButtonFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ButtonFrame.BorderSizePixel = 0
		ButtonFrame.ClipsDescendants = true
		ButtonFrame.Size = UDim2.new(1, -6, 0, 30)
		ButtonFrame.ZIndex = 6

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = ButtonFrame

		PText.Name = Airflow:RandomString()
		PText.Parent = ButtonFrame
		PText.AnchorPoint = Vector2.new(0.5, 0.5)
		PText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		PText.BackgroundTransparency = 1.000
		PText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		PText.BorderSizePixel = 0
		PText.Position = UDim2.new(0.5, 0, 0.5, 0)
		PText.Size = UDim2.new(1, -20, 0, 20)
		PText.ZIndex = 7
		PText.Font = Enum.Font.GothamMedium
		PText.Text = config.Name
		PText.TextColor3 = Color3.fromRGB(255, 255, 255)
		PText.TextSize = 14.000
		PText.TextWrapped = true
		PText.TextTransparency = 1

		Airflow:NewInput(ButtonFrame,config.Callback);
		Airflow:Hover(ButtonFrame);

		if OnChange:GetAttribute('Value') then
			task.delay(0.5,Airflow.CreateAnimation,Airflow,PText,0.5,nil,{
				TextTransparency = 0
			})

			task.delay(0.4,Airflow.CreateAnimation,Airflow,ButtonFrame,0.5,nil,{
				BackgroundTransparency = 0.800,
				Size = UDim2.new(1, -2, 0, 34)
			});
		end;

		local VisibleAnimation = function(value)
			if value then
				task.wait(delayTick);

				Airflow:CreateAnimation(ButtonFrame,0.7,nil,{
					BackgroundTransparency = 0.800,
					Size = UDim2.new(1, -2, 0, 34)
				})

				Airflow:CreateAnimation(PText,0.7,nil,{
					TextTransparency = 0
				})
			else
				Airflow:CreateAnimation(PText,0.6,nil,{
					TextTransparency = 1
				})

				Airflow:CreateAnimation(ButtonFrame,0.5,nil,{
					BackgroundTransparency = 1,
					Size = UDim2.new(1, -6, 0, 34)
				})
			end
		end;

		ElementId += 1;

		local tableback = {
			Edit = function(self , Value)
				PText.Text = Value				
			end,
			Visible = function(self , Value)
				ButtonFrame.Visible = Value	
			end,
			Fire = config.Callback,
			Destroy = function(self)
				ButtonFrame:Destroy();		
			end,
			Signal = __sniperHubConnect(OnChange.Event,VisibleAnimation)
		};

		ElementIDs[ID] = {
			Name = config.Name,
			ID = ID,
			Type = "Button",
			API = tableback,
		};

		return tableback
	end;

	function elements:AddToggle(config)
		config = config or {};
		config.Name = config.Name or "Toggle";
		config.Callback = config.Callback or function() end;
		config.Default = config.Default or false;

		local ID = ElementId;
		local ToggleFrame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local PText = Instance.new("TextLabel")
		local block = Instance.new("Frame")
		local UICorner_2 = Instance.new("UICorner")
		local circle = Instance.new("Frame")
		local UICorner_3 = Instance.new("UICorner")

		ToggleFrame.Name = Airflow:RandomString()
		ToggleFrame.Parent = element
		ToggleFrame.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
		ToggleFrame.BackgroundTransparency = 1
		ToggleFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ToggleFrame.BorderSizePixel = 0
		ToggleFrame.ClipsDescendants = true
		ToggleFrame.Size = UDim2.new(1, -6, 0, 30)
		ToggleFrame.ZIndex = 6

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = ToggleFrame

		PText.Name = Airflow:RandomString()
		PText.Parent = ToggleFrame
		PText.AnchorPoint = Vector2.new(0, 0.5)
		PText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		PText.BackgroundTransparency = 1.000
		PText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		PText.BorderSizePixel = 0
		PText.Position = UDim2.new(0, 10, 0.5, 0)
		PText.Size = UDim2.new(1, 50, 0, 20)
		PText.ZIndex = 7
		PText.Font = Enum.Font.GothamMedium
		PText.Text = config.Name;
		PText.TextColor3 = Color3.fromRGB(255, 255, 255)
		PText.TextSize = 13.000
		PText.TextTransparency = 1
		PText.TextWrapped = true
		PText.TextXAlignment = Enum.TextXAlignment.Left

		block.Name = Airflow:RandomString()
		block.Parent = ToggleFrame
		block.AnchorPoint = Vector2.new(1, 0.5)
		block.BackgroundColor3 = Color3.fromRGB(36, 35, 35)
		block.BackgroundTransparency = 1
		block.BorderColor3 = Color3.fromRGB(0, 0, 0)
		block.BorderSizePixel = 0
		block.Position = UDim2.new(1, -10, 0.5, 0)
		block.Size = UDim2.new(0, 35, 0, 16)
		block.ZIndex = 7

		UICorner_2.CornerRadius = UDim.new(1, 0)
		UICorner_2.Parent = block

		circle.Name = Airflow:RandomString()
		circle.Parent = block
		circle.AnchorPoint = Vector2.new(0.5, 0.5)
		circle.BackgroundColor3 = windowConfig.Hightlight or Color3.fromRGB(163, 128, 216)
		circle.BorderColor3 = Color3.fromRGB(0, 0, 0)
		circle.BorderSizePixel = 0
		circle.Position = UDim2.new(0.75, 0, 0.5, 0)
		circle.Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
		circle.SizeConstraint = Enum.SizeConstraint.RelativeYY
		circle.ZIndex = 8
		circle.BackgroundTransparency = 1;

		UICorner_3.CornerRadius = UDim.new(1, 0)
		UICorner_3.Parent = circle

		if OnChange:GetAttribute('Value') then
			task.delay(0.5,Airflow.CreateAnimation,Airflow,circle,0.5,nil,{
				BackgroundTransparency = 0
			})
			task.delay(0.5,Airflow.CreateAnimation,Airflow,block,0.5,nil,{
				BackgroundTransparency = 0.5
			})
			task.delay(0.5,Airflow.CreateAnimation,Airflow,PText,0.5,nil,{
				TextTransparency = 0.3
			})
			task.delay(0.4,Airflow.CreateAnimation,Airflow,ToggleFrame,0.5,nil,{
				BackgroundTransparency = 0.800,
				Size = UDim2.new(1, -2, 0, 34)
			})
		end;

		local Change = function(value)
			if value then
				Airflow:CreateAnimation(circle,0.5,nil,{
					BackgroundColor3 = windowConfig.Hightlight or Color3.fromRGB(163, 128, 216),
					Position = UDim2.new(0.75, 0, 0.5, 0)
				});
			else
				Airflow:CreateAnimation(circle,0.5,nil,{
					BackgroundColor3 = Color3.fromRGB(216, 216, 216),
					Position = UDim2.new(0.25, 0, 0.5, 0)
				});
			end;
		end;

		Change(config.Default);

		ElementConfigs["Toggle_"..config.Name.."_"..tostring(ID)] = {
			Value = config.Default;
		};

		local BindableToggle = Instance.new("BindableEvent",ToggleFrame);
		Airflow:NewInput(ToggleFrame,function()
			config.Default = not config.Default;

			BindableToggle:Fire(config.Default);

			ElementConfigs["Toggle_"..config.Name.."_"..tostring(ID)] = {
				Value = config.Default;
			};

			Change(config.Default)
			config.Callback(config.Default)
		end);

		Airflow:Hover(ToggleFrame);

		ElementId += 1;

		local tableback = {
			Edit = function(self , Value)
				PText.Text = Value				
			end,

			SetValue = function(self , Value)
				config.Default = Value;
				Change(config.Default);

				ElementConfigs["Toggle_"..config.Name.."_"..tostring(ID)] = {
					Value = config.Default;
				};

				BindableToggle:Fire(config.Default);

				config.Callback(config.Default)
			end,

			Visible = function(self , Value)
				ToggleFrame.Visible = Value		
			end,

			AutomaticVisible = function(self , config) : RBXScriptSignal
				config = config or {};
				config.Target = config.Target;
				config.Elements = config.Elements or {};

				local callback = function(val)
					if val == config.Target then
						for i ,v in next , config.Elements do
							v:Visible(true);
						end;
					else
						for i ,v in next , config.Elements do
							v:Visible(false);
						end;
					end;
				end;

				callback(config.Default);

				return __sniperHubConnect(BindableToggle.Event,callback);
			end,

			Destroy = function(self)
				ToggleFrame:Destroy();		
			end,

			Signal = __sniperHubConnect(OnChange.Event,function(value)
				if value then
					task.wait(delayTick);

					Airflow:CreateAnimation(ToggleFrame,0.7,nil,{
						BackgroundTransparency = 0.800,
						Size = UDim2.new(1, -2, 0, 34)
					})

					Airflow:CreateAnimation(PText,0.7,nil,{
						TextTransparency = 0.3
					})

					Airflow:CreateAnimation(block,0.7,nil,{
						BackgroundTransparency = 0.5
					});

					Airflow:CreateAnimation(circle,0.7,nil,{
						BackgroundTransparency = 0
					})

					Change(config.Default);
				else
					Change(false);

					Airflow:CreateAnimation(block,0.5,nil,{
						BackgroundTransparency = 1
					});

					Airflow:CreateAnimation(circle,0.5,nil,{
						BackgroundTransparency = 1
					})

					Airflow:CreateAnimation(PText,0.5,nil,{
						TextTransparency = 1
					})

					Airflow:CreateAnimation(ToggleFrame,0.5,nil,{
						BackgroundTransparency = 1,
						Size = UDim2.new(1, -6, 0, 34)
					})
				end
			end)
		};

		ElementIDs[ID] = {
			Name = config.Name,
			ID = ID,
			Type = "Toggle",
			API = tableback,
			IDCode = "Toggle_"..config.Name.."_"..tostring(ID),
		};

		return tableback
	end;

	function elements:AddSlider(config)
		config = config or {};
		config.Name = config.Name or "Slider";
		config.Callback = config.Callback or function() end;
		config.Min = config.Min or 0;
		config.Max = config.Max or 100;
		config.Round = config.Round or 0;
		config.Default = config.Default or config.Min;
		config.Type = config.Type or "";
		config.ValueTexts = config.ValueTexts or {};

		local ID = ElementId;
		local SliderFrame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local PText = Instance.new("TextLabel")
		local VText = Instance.new("TextLabel")
		local wheel = Instance.new("Frame")
		local UICorner_2 = Instance.new("UICorner")
		local slide = Instance.new("Frame")
		local UICorner_3 = Instance.new("UICorner")
		local UIGradient = Instance.new("UIGradient")
		local bth = Instance.new("Frame")
		local UICorner_4 = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")

		SliderFrame.Name = Airflow:RandomString()
		SliderFrame.Parent = element
		SliderFrame.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
		SliderFrame.BackgroundTransparency = 1
		SliderFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SliderFrame.BorderSizePixel = 0
		SliderFrame.Size = UDim2.new(1, -6, 0, 44)
		SliderFrame.ZIndex = 6

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = SliderFrame

		PText.Name = Airflow:RandomString()
		PText.Parent = SliderFrame
		PText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		PText.BackgroundTransparency = 1.000
		PText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		PText.BorderSizePixel = 0
		PText.Position = UDim2.new(0, 10, 0, 7)
		PText.Size = UDim2.new(1, 50, 0, 20)
		PText.ZIndex = 7
		PText.Font = Enum.Font.GothamMedium
		PText.Text = config.Name
		PText.TextColor3 = Color3.fromRGB(255, 255, 255)
		PText.TextSize = 13.000
		PText.TextTransparency = 1
		PText.TextWrapped = true
		PText.TextXAlignment = Enum.TextXAlignment.Left

		VText.Name = Airflow:RandomString()
		VText.Parent = SliderFrame
		VText.AnchorPoint = Vector2.new(1, 0)
		VText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		VText.BackgroundTransparency = 1.000
		VText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		VText.BorderSizePixel = 0
		VText.Position = UDim2.new(1, -10, 0, 7)
		VText.Size = UDim2.new(1, -30, 0, 20)
		VText.ZIndex = 7
		VText.Font = Enum.Font.GothamMedium
		VText.Text = tostring(config.Default)..tostring(config.Type)
		VText.TextColor3 = Color3.fromRGB(255, 255, 255)
		VText.TextSize = 13.000
		VText.TextWrapped = true
		VText.TextXAlignment = Enum.TextXAlignment.Right
		VText.TextTransparency = 1;

		wheel.Name = Airflow:RandomString()
		wheel.Parent = SliderFrame
		wheel.AnchorPoint = Vector2.new(0.5, 1)
		wheel.BackgroundColor3 = Color3.fromRGB(43, 43, 43)
		wheel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		wheel.BorderSizePixel = 0
		wheel.Position = UDim2.new(0.5, 0, 1, -11)
		wheel.Size = UDim2.new(1, -25, 0, 7)
		wheel.ZIndex = 7
		wheel.BackgroundTransparency = 1;

		UICorner_2.CornerRadius = UDim.new(0, 4)
		UICorner_2.Parent = wheel

		slide.Name = Airflow:RandomString()
		slide.Parent = wheel
		slide.BackgroundColor3 = windowConfig.Hightlight or Color3.fromRGB(163, 128, 216)
		slide.BorderColor3 = Color3.fromRGB(0, 0, 0)
		slide.BorderSizePixel = 0
		slide.Size = UDim2.new((config.Default - config.Min) / (config.Max - config.Min), 0, 1, 0)
		slide.ZIndex = 8
		slide.BackgroundTransparency = 1;

		UICorner_3.CornerRadius = UDim.new(0, 4)
		UICorner_3.Parent = slide

		UIGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0.00, Color3.fromRGB(165, 165, 165)), ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 255, 255))}
		UIGradient.Parent = slide

		bth.Name = Airflow:RandomString()
		bth.Parent = slide
		bth.AnchorPoint = Vector2.new(1, 0.5)
		bth.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		bth.BorderColor3 = Color3.fromRGB(0, 0, 0)
		bth.BorderSizePixel = 0
		bth.Position = UDim2.new(1, 5, 0.5, 0)
		bth.Size = UDim2.new(0, 10, 0, 10)
		bth.ZIndex = 9
		bth.BackgroundTransparency = 1

		UICorner_4.CornerRadius = UDim.new(1, 0)
		UICorner_4.Parent = bth

		UIStroke.Thickness = 4.000
		UIStroke.Transparency = 1
		UIStroke.Color = Color3.fromRGB(255, 255, 255)
		UIStroke.Parent = bth	

		if OnChange:GetAttribute('Value') then
			task.delay(0.7,Airflow.CreateAnimation,Airflow,UIStroke,0.5,nil,{
				Transparency = 0.9,
			})

			task.delay(0.6,Airflow.CreateAnimation,Airflow,bth,0.5,nil,{
				BackgroundTransparency = 0,
			})

			task.delay(0.55,Airflow.CreateAnimation,Airflow,slide,0.5,nil,{
				BackgroundTransparency = 0,
			})

			task.delay(0.5,Airflow.CreateAnimation,Airflow,wheel,0.5,nil,{
				BackgroundTransparency = 0,
			})

			task.delay(0.5,Airflow.CreateAnimation,Airflow,VText,0.5,nil,{
				TextTransparency = 0,
			})

			task.delay(0.5,Airflow.CreateAnimation,Airflow,PText,0.5,nil,{
				TextTransparency = 0.3,
			})

			task.delay(0.4,Airflow.CreateAnimation,Airflow,SliderFrame,0.5,nil,{
				BackgroundTransparency = 0.800,
				Size = UDim2.new(1, -2, 0, 50)
			})
		end

		Airflow:Hover(SliderFrame)

		ElementConfigs["Slider_"..config.Name.."_"..tostring(ID)] = {
			Value = config.Default,
		};

		local IsHold = false;

		local function update(Input)
			local SizeScale = math.clamp((((Input.Position.X) - wheel.AbsolutePosition.X) / wheel.AbsoluteSize.X), 0, 1);
			local Main = ((config.Max - config.Min) * SizeScale) + config.Min;
			local Value = Airflow:Rounding(Main,config.Round);
			local PositionX = UDim2.fromScale(SizeScale, 1);
			local normalized = (Value - config.Min) / (config.Max - config.Min);

			TweenService:Create(slide , TweenInfo.new(0.2),{
				Size = UDim2.new(normalized, 0, 1, 0)
			}):Play();

			config.Default = Value;
			VText.Text = (config.ValueTexts[Value] and config.ValueTexts[Value]) or tostring(Value)..tostring(config.Type);

			ElementConfigs["Slider_"..config.Name.."_"..tostring(ID)] = {
				Value = config.Default,
			};

			config.Callback(Value)
		end;

		__sniperHubConnect(wheel.InputBegan,function(Input)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
				IsHold = true
				update(Input)
			end
		end)

		__sniperHubConnect(wheel.InputEnded,function(Input)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
				if UserInputService.TouchEnabled then
					if not Airflow:IsMouseOverFrame(SliderFrame) then
						IsHold = false
					end;
				else
					IsHold = false
				end;
			end
		end)

		__sniperHubConnect(UserInputService.InputChanged,function(Input)
			if IsHold then
				if (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch)  then
					if UserInputService.TouchEnabled then
						if not Airflow:IsMouseOverFrame(SliderFrame) then
							IsHold = false
						else
							update(Input)
						end;
					else
						update(Input)
					end;
				end;
			end;
		end);

		ElementId += 1;

		local tableback = {
			Edit = function(self , Value)
				PText.Text = Value				
			end,

			SetValue = function(self , Value)
				config.Default = Value;
				slide.Size = UDim2.new((config.Default - config.Min) / (config.Max - config.Min), 0, 1, 0);
				VText.Text = (config.ValueTexts[Value] and config.ValueTexts[Value]) or tostring(Value)..tostring(config.Type);

				ElementConfigs["Slider_"..config.Name.."_"..tostring(ID)] = {
					Value = config.Default,
				};

				config.Callback(Value)
			end,

			Visible = function(self , Value)
				SliderFrame.Visible = Value		
			end,

			Destroy = function(self)
				SliderFrame:Destroy();		
			end,

			Signal = __sniperHubConnect(OnChange.Event,function(value)
				if value then
					task.wait(delayTick);

					Airflow:CreateAnimation(SliderFrame,0.7,nil,{
						BackgroundTransparency = 0.800,
						Size = UDim2.new(1, -2, 0, 50)
					})

					Airflow:CreateAnimation(PText,0.7,nil,{
						TextTransparency = 0.3
					})

					Airflow:CreateAnimation(VText,0.6,nil,{
						TextTransparency = 0,
					})

					Airflow:CreateAnimation(wheel,0.7,nil,{
						BackgroundTransparency = 0,
					})

					Airflow:CreateAnimation(slide,0.7,nil,{
						BackgroundTransparency = 0,
						Size = UDim2.new((config.Default - config.Min) / (config.Max - config.Min), 0, 1, 0)
					})

					Airflow:CreateAnimation(bth,0.6,nil,{
						BackgroundTransparency = 0,
					})

					Airflow:CreateAnimation(UIStroke,0.7,nil,{
						Transparency = 0.9,
					})
				else
					Airflow:CreateAnimation(SliderFrame,0.5,nil,{
						BackgroundTransparency = 1,
						Size = UDim2.new(1, -6, 0, 50)
					})

					Airflow:CreateAnimation(PText,0.5,nil,{
						TextTransparency = 1
					})

					Airflow:CreateAnimation(VText,0.5,nil,{
						TextTransparency = 1,
					})

					Airflow:CreateAnimation(wheel,0.5,nil,{
						BackgroundTransparency = 1,
					})

					Airflow:CreateAnimation(slide,0.5,nil,{
						BackgroundTransparency = 1,
						Size = UDim2.new(0, 0, 1, 0)
					})

					Airflow:CreateAnimation(bth,0.5,nil,{
						BackgroundTransparency = 1,
					})

					Airflow:CreateAnimation(UIStroke,0.5,nil,{
						Transparency = 1,
					})
				end
			end)
		};

		ElementIDs[ID] = {
			Name = config.Name,
			ID = ID,
			Type = "Slider",
			API = tableback,
			IDCode = "Slider_"..config.Name.."_"..tostring(ID),
		};

		return tableback
	end;

	function elements:AddKeybind(config)
		config = config or {};
		config.Name = config.Name or "Keybind";
		config.Callback = config.Callback or function() end;
		config.Default = config.Default or "None";

		local Keys = {
			One = '1',
			Two = '2',
			Three = '3',
			Four = '4',
			Five = '5',
			Six = '6',
			Seven = '7',
			Eight = '8',
			Nine = '9',
			Zero = '0',
			['Minus'] = "-",
			['Plus'] = "+",
			BackSlash = "\\",
			Slash = "/",
			Period = '.',
			Semicolon = ';',
			Colon = ":",
			LeftControl = "LCtrl",
			RightControl = "RCtrl",
			LeftShift = "LShift",
			RightShift = "RShift",
			Return = "Enter",
			LeftBracket = "[",
			RightBracket = "]",
			Quote = "'",
			Comma = ",",
			Equals = "=",
			LeftSuper = "Windows"
		};

		local ID = ElementId;
		local GetItem = function(item)
			if item then
				if typeof(item) == 'EnumItem' then
					return Keys[item.Name] or item.Name;
				else
					return Keys[tostring(item)] or tostring(item);
				end;
			else
				return 'NONE';
			end;
		end;

		local KeybindFrame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local PText = Instance.new("TextLabel")
		local block = Instance.new("Frame")
		local UICorner_2 = Instance.new("UICorner")
		local VText = Instance.new("TextLabel")

		KeybindFrame.Name = Airflow:RandomString()
		KeybindFrame.Parent = element
		KeybindFrame.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
		KeybindFrame.BackgroundTransparency = 1
		KeybindFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		KeybindFrame.BorderSizePixel = 0
		KeybindFrame.ClipsDescendants = true
		KeybindFrame.Size = UDim2.new(1, -6, 0, 30)
		KeybindFrame.ZIndex = 6

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = KeybindFrame

		PText.Name = Airflow:RandomString()
		PText.Parent = KeybindFrame
		PText.AnchorPoint = Vector2.new(0, 0.5)
		PText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		PText.BackgroundTransparency = 1.000
		PText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		PText.BorderSizePixel = 0
		PText.Position = UDim2.new(0, 10, 0.5, 0)
		PText.Size = UDim2.new(1, 50, 0, 20)
		PText.ZIndex = 7
		PText.Font = Enum.Font.GothamMedium
		PText.Text = config.Name
		PText.TextColor3 = Color3.fromRGB(255, 255, 255)
		PText.TextSize = 13.000
		PText.TextTransparency = 1
		PText.TextWrapped = true
		PText.TextXAlignment = Enum.TextXAlignment.Left

		block.Name = Airflow:RandomString()
		block.Parent = KeybindFrame
		block.AnchorPoint = Vector2.new(1, 0.5)
		block.BackgroundColor3 = Color3.fromRGB(50, 49, 48)
		block.BackgroundTransparency = 1
		block.BorderColor3 = Color3.fromRGB(0, 0, 0)
		block.BorderSizePixel = 0
		block.Position = UDim2.new(1, -10, 0.5, 0)
		block.Size = UDim2.new(0, 55, 0, 22)
		block.ZIndex = 7

		UICorner_2.CornerRadius = UDim.new(0, 5)
		UICorner_2.Parent = block

		VText.Name = Airflow:RandomString()
		VText.Parent = block
		VText.AnchorPoint = Vector2.new(0.5, 0.5)
		VText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		VText.BackgroundTransparency = 1.000
		VText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		VText.BorderSizePixel = 0
		VText.Position = UDim2.new(0.5, 0, 0.5, 0)
		VText.Size = UDim2.new(1, -10, 0, 20)
		VText.ZIndex = 7
		VText.Font = Enum.Font.GothamMedium
		VText.Text = GetItem(config.Default);
		VText.TextColor3 = Color3.fromRGB(255, 255, 255)
		VText.TextSize = 13.000
		VText.TextWrapped = true
		VText.TextTransparency = 1;

		if OnChange:GetAttribute('Value') then
			task.delay(0.5,Airflow.CreateAnimation,Airflow,VText,0.5,nil,{
				TextTransparency = 0,
			})

			task.delay(0.5,Airflow.CreateAnimation,Airflow,block,0.5,nil,{
				BackgroundTransparency = 0.5,
			})

			task.delay(0.5,Airflow.CreateAnimation,Airflow,PText,0.5,nil,{
				TextTransparency = 0.3,
			})

			task.delay(0.4,Airflow.CreateAnimation,Airflow,KeybindFrame,0.5,nil,{
				BackgroundTransparency = 0.800,
				Size = UDim2.new(1, -2, 0, 35)
			})
		end;

		Airflow:Hover(KeybindFrame);

		local UpdateScale = function()
			local BindLabelScale = TextService:GetTextSize(VText.Text,VText.TextSize,VText.Font,Vector2.new(math.huge,math.huge));

			TweenService:Create(block,TweenInfo.new(0.1),{
				Size = UDim2.new(0, BindLabelScale.X + 22, 0, 22)
			}):Play();
		end;

		UpdateScale();

		local IsBinding = false;
		Airflow:NewInput(block,function()
			if IsBinding then
				return;
			end;

			VText.Text = "...";

			UpdateScale();

			local Selected = nil;
			while not Selected do
				local Key = UserInputService.InputBegan:Wait();

				if Key.KeyCode ~= Enum.KeyCode.Unknown then
					Selected = Key.KeyCode;
				else
					if Key.UserInputType == Enum.UserInputType.MouseButton1 then
						Selected = "MouseLeft";
					elseif Key.UserInputType == Enum.UserInputType.MouseButton2 then
						Selected = "MouseRight";
					end;
				end;
			end;

			config.Default = Selected;

			VText.Text = GetItem(Selected);

			UpdateScale();

			IsBinding = false;

			ElementConfigs["Keybind_"..config.Name.."_"..tostring(ID)] = {
				Value = (typeof(Selected) == "string" and Selected or Selected.Name),
			};

			config.Callback(typeof(Selected) == "string" and Selected or Selected.Name);
		end);

		ElementConfigs["Keybind_"..config.Name.."_"..tostring(ID)] = {
			Value = (typeof(config.Default) == "string" and config.Default or config.Default.Name),
		};

		ElementId += 1;

		local tableback  ={
			Edit = function(self , Value)
				PText.Text = Value				
			end,

			SetValue = function(self , Value)
				config.Default = Value;
				VText.Text = GetItem(config.Default);

				UpdateScale();

				local Key = (typeof(config.Default) == "string" and config.Default or config.Default.Name);

				ElementConfigs["Keybind_"..config.Name.."_"..tostring(ID)] = {
					Value = Key,
				};

				config.Callback(Key);
			end,

			Visible = function(self , Value)
				KeybindFrame.Visible = Value		
			end,

			Destroy = function(self)
				KeybindFrame:Destroy();		
			end,

			Signal = __sniperHubConnect(OnChange.Event,function(value)
				if value then
					task.wait(delayTick);

					Airflow:CreateAnimation(KeybindFrame,0.7,nil,{
						BackgroundTransparency = 0.800,
						Size = UDim2.new(1, -2, 0, 35)
					})

					Airflow:CreateAnimation(block,0.6,nil,{
						BackgroundTransparency = 0.5,
					})

					Airflow:CreateAnimation(PText,0.7,nil,{
						TextTransparency = 0.3,
					})

					Airflow:CreateAnimation(VText,0.6,nil,{
						TextTransparency = 0,
					})
				else
					Airflow:CreateAnimation(KeybindFrame,0.5,nil,{
						BackgroundTransparency = 1,
						Size = UDim2.new(1, -6, 0, 35)
					})

					Airflow:CreateAnimation(block,0.5,nil,{
						BackgroundTransparency = 1,
					})

					Airflow:CreateAnimation(PText,0.5,nil,{
						TextTransparency = 1,
					})

					Airflow:CreateAnimation(VText,0.5,nil,{
						TextTransparency = 1,
					})
				end
			end)
		};

		ElementIDs[ID] = {
			Name = config.Name,
			ID = ID,
			Type = "Keybind",
			API = tableback,
			IDCode = "Keybind_"..config.Name.."_"..tostring(ID),
		};

		return tableback
	end;

	function elements:AddTextbox(config)
		config = config or {};
		config.Name = config.Name or "TextBox";
		config.Default = config.Default or "";
		config.Placeholder = config.Placeholder or "	";
		config.Numeric = config.Numeric or false;
		config.Finished = config.Finished or false;
		config.Callback = config.Callback or function() end;

		local ID = ElementId;

		local TextboxFrame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local PText = Instance.new("TextLabel")
		local block = Instance.new("Frame")
		local UICorner_2 = Instance.new("UICorner")
		local TextBox = Instance.new("TextBox")

		TextboxFrame.Name = Airflow:RandomString()
		TextboxFrame.Parent = element
		TextboxFrame.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
		TextboxFrame.BackgroundTransparency = 1
		TextboxFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextboxFrame.BorderSizePixel = 0
		TextboxFrame.ClipsDescendants = true
		TextboxFrame.Size = UDim2.new(1, -2, 0, 45)
		TextboxFrame.ZIndex = 6

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = TextboxFrame

		PText.Name = Airflow:RandomString()
		PText.Parent = TextboxFrame
		PText.AnchorPoint = Vector2.new(0, 0.5)
		PText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		PText.BackgroundTransparency = 1.000
		PText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		PText.BorderSizePixel = 0
		PText.Position = UDim2.new(0, 10, 0.5, 0)
		PText.Size = UDim2.new(1, 50, 0, 20)
		PText.ZIndex = 7
		PText.Font = Enum.Font.GothamMedium
		PText.Text = config.Name
		PText.TextColor3 = Color3.fromRGB(255, 255, 255)
		PText.TextSize = 13.000
		PText.TextTransparency = 1
		PText.TextWrapped = true
		PText.TextXAlignment = Enum.TextXAlignment.Left

		block.Name = Airflow:RandomString()
		block.Parent = TextboxFrame
		block.AnchorPoint = Vector2.new(1, 0.5)
		block.BackgroundColor3 = Color3.fromRGB(36, 35, 35)
		block.BackgroundTransparency = 1
		block.BorderColor3 = Color3.fromRGB(0, 0, 0)
		block.BorderSizePixel = 0
		block.ClipsDescendants = true
		block.Position = UDim2.new(1, -10, 0.5, 0)
		block.Size = UDim2.new(0, 65, 0, 25)
		block.ZIndex = 7

		UICorner_2.CornerRadius = UDim.new(0, 4)
		UICorner_2.Parent = block

		TextBox.Parent = block
		TextBox.AnchorPoint = Vector2.new(0.5, 0.5)
		TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextBox.BackgroundTransparency = 1.000
		TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextBox.BorderSizePixel = 0
		TextBox.Position = UDim2.new(0.5, 0, 0.5, 0)
		TextBox.Size = UDim2.new(1, -10, 1, -5)
		TextBox.ZIndex = 8
		TextBox.ClearTextOnFocus = false
		TextBox.Font = Enum.Font.GothamMedium
		TextBox.PlaceholderText = config.Placeholder
		TextBox.Text = config.Default
		TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextBox.TextSize = 10.000
		TextBox.TextTransparency = 1;
		TextBox.TextXAlignment = Enum.TextXAlignment.Left

		local Update = function()
			local scale = TextService:GetTextSize(TextBox.Text,TextBox.TextSize,TextBox.Font,Vector2.new(math.huge,math.huge));
			local Base = TextService:GetTextSize(TextBox.PlaceholderText,TextBox.TextSize,TextBox.Font,Vector2.new(math.huge,math.huge));
			local Sty = TextService:GetTextSize(PText.Text,PText.TextSize,PText.Font,Vector2.new(math.huge,math.huge));

			local MainScale = ((scale.X > Base.X) and scale.X) or Base.X;

			if scale.X > (Base.X + 5) then
				TextBox.TextXAlignment = Enum.TextXAlignment.Left;
			else
				TextBox.TextXAlignment = Enum.TextXAlignment.Center;
			end;

			Airflow:CreateAnimation(block,0.3,nil,{
				Size = UDim2.new(0, math.min(MainScale + 10,TextboxFrame.AbsoluteSize.X - (Sty.X + 25)), 0, 25)
			})
		end;

		if OnChange:GetAttribute('Value') then
			task.delay(0.5,Airflow.CreateAnimation,Airflow,block,0.5,nil,{
				BackgroundTransparency = 0.500
			})

			task.delay(0.5,Airflow.CreateAnimation,Airflow,PText,0.5,nil,{
				TextTransparency = 0.3
			})

			task.delay(0.5,Airflow.CreateAnimation,Airflow,TextBox,0.5,nil,{
				TextTransparency = 0
			})

			task.delay(0.4,Airflow.CreateAnimation,Airflow,TextboxFrame,0.5,nil,{
				BackgroundTransparency = 0.800,
			})
		end;

		Update();

		__sniperHubConnect(TextBox:GetPropertyChangedSignal('Text'),Update);

		ElementConfigs["TextBox_"..config.Name.."_"..tostring(ID)] = {
			Value = config.Default,
		};

		local parse = function(text)
			if not text then
				return "";	
			end;

			if config.Numeric then
				local out = string.gsub(tostring(text), '[^0-9.]', '')

				if tonumber(out) then
					return tonumber(out);
				end;

				return nil;
			end;

			return text;
		end;

		Airflow:Hover(TextboxFrame);

		if config.Finished then

			__sniperHubConnect(TextBox:GetPropertyChangedSignal('Text'),function()
				TextBox.Text = parse(TextBox.Text);
			end);

			__sniperHubConnect(TextBox.FocusLost,function()
				local value = parse(TextBox.Text);

				if value then
					TextBox.Text = tostring(value);
					config.Callback(value);
				end;

				ElementConfigs["TextBox_"..config.Name.."_"..tostring(ID)] = {
					Value = value,
				};
			end)

		else
			__sniperHubConnect(TextBox:GetPropertyChangedSignal('Text'),function()
				local value = parse(TextBox.Text);

				if value then
					TextBox.Text = tostring(value);

					config.Callback(value);
				else
					TextBox.Text = string.gsub(TextBox.Text, '[^0-9.]', '');
				end;

				ElementConfigs["TextBox_"..config.Name.."_"..tostring(ID)] = {
					Value = value,
				};
			end);
		end;

		ElementId += 1;

		local tableback = {
			Edit = function(self , Value)
				PText.Text = Value;
			end,

			SetValue = function(self , value)
				TextBox.Text = parse(value);

				ElementConfigs["TextBox_"..config.Name.."_"..tostring(ID)] = {
					Value = parse(value),
				};

				config.Callback(value);
			end,

			Visible = function(self , Value)
				TextboxFrame.Visible = Value		
			end,

			Destroy = function(self)
				TextboxFrame:Destroy();		
			end,

			Signal = __sniperHubConnect(OnChange.Event,function(value)
				if value then
					task.wait(delayTick);

					Airflow:CreateAnimation(block,0.7,nil,{
						BackgroundTransparency = 0.500
					})

					Airflow:CreateAnimation(PText,0.7,nil,{
						TextTransparency = 0.3
					})

					Airflow:CreateAnimation(TextBox,0.7,nil,{
						TextTransparency = 0
					})

					Airflow:CreateAnimation(TextboxFrame,0.6,nil,{
						BackgroundTransparency = 0.800,
					})

				else
					Airflow:CreateAnimation(block,0.5,nil,{
						BackgroundTransparency = 1
					})

					Airflow:CreateAnimation(PText,0.5,nil,{
						TextTransparency = 1
					})

					Airflow:CreateAnimation(TextBox,0.5,nil,{
						TextTransparency = 1
					})

					Airflow:CreateAnimation(TextboxFrame,0.5,nil,{
						BackgroundTransparency = 1,
					})
				end
			end)
		};

		ElementIDs[ID] = {
			Name = config.Name,
			ID = ID,
			Type = "TextBox",
			API = tableback,
			IDCode = "TextBox_"..config.Name.."_"..tostring(ID),
		};

		return tableback
	end;

	function elements:AddColorPicker(config)
		config = config or {};
		config.Name = config.Name or "ColorPicker";
		config.Default = config.Default or Color3.fromRGB(255,255,255);
		config.Callback = config.Callback or function() end;

		local ID = ElementId;
		local ColorPickerFrame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local PText = Instance.new("TextLabel")
		local block = Instance.new("Frame")
		local UICorner_2 = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local TextButton = Instance.new("TextButton")

		ColorPickerFrame.Name = Airflow:RandomString()
		ColorPickerFrame.Parent = element;
		ColorPickerFrame.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
		ColorPickerFrame.BackgroundTransparency = 1
		ColorPickerFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ColorPickerFrame.BorderSizePixel = 0
		ColorPickerFrame.Size = UDim2.new(1, -2, 0, 40)
		ColorPickerFrame.ZIndex = 6

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = ColorPickerFrame

		PText.Name = Airflow:RandomString()
		PText.Parent = ColorPickerFrame
		PText.AnchorPoint = Vector2.new(0, 0.5)
		PText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		PText.BackgroundTransparency = 1.000
		PText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		PText.BorderSizePixel = 0
		PText.Position = UDim2.new(0, 10, 0.5, 0)
		PText.Size = UDim2.new(1, 50, 0, 20)
		PText.ZIndex = 7
		PText.Font = Enum.Font.GothamMedium
		PText.Text = config.Name
		PText.TextColor3 = Color3.fromRGB(255, 255, 255)
		PText.TextSize = 13.000
		PText.TextTransparency = 1
		PText.TextWrapped = true

		PText.TextXAlignment = Enum.TextXAlignment.Left

		block.Name = Airflow:RandomString()
		block.Parent = ColorPickerFrame
		block.AnchorPoint = Vector2.new(1, 0.5)
		block.BackgroundColor3 = config.Default;
		block.BorderColor3 = Color3.fromRGB(0, 0, 0)
		block.BorderSizePixel = 0
		block.Position = UDim2.new(1, -10, 0.5, 0)
		block.Size = UDim2.new(0, 45, 0, 20)
		block.ZIndex = 7
		block.BackgroundTransparency = 1;

		UICorner_2.CornerRadius = UDim.new(0, 4)
		UICorner_2.Parent = block

		UIStroke.Transparency = 0.380
		UIStroke.Color = Color3.fromRGB(88, 88, 88)
		UIStroke.Parent = block

		TextButton.Parent = ColorPickerFrame
		TextButton.BackgroundTransparency = 1.000
		TextButton.Size = UDim2.new(1, 0, 1, 0)
		TextButton.ZIndex = 16
		TextButton.TextTransparency = 1.000

		if OnChange:GetAttribute('Value') then
			task.delay(0.5,Airflow.CreateAnimation,Airflow,block,0.5,nil,{
				BackgroundTransparency = 0
			})

			task.delay(0.5,Airflow.CreateAnimation,Airflow,PText,0.5,nil,{
				TextTransparency = 0.3
			})

			task.delay(0.4,Airflow.CreateAnimation,Airflow,ColorPickerFrame,0.5,nil,{
				BackgroundTransparency = 0.800,
			})
		end;

		local Detector = function(color)
			config.Default = color;

			local R,G,B = color.R * 255,color.G * 255,color.B * 255;

			Airflow:CreateAnimation(block,0.7,nil,{
				BackgroundColor3 = config.Default;
			});

			ElementConfigs["ColorPicker_"..config.Name.."_"..tostring(ID)] = {
				Value = {R,G,B},
			};

			config.Callback(color);
		end;


		do
			local R,G,B = config.Default.R * 255,config.Default.G * 255,config.Default.B * 255;

			ElementConfigs["ColorPicker_"..config.Name.."_"..tostring(ID)] = {
				Value = {R,G,B},
			};
		end;

		__sniperHubConnect(TextButton.MouseButton1Click,function()
			task.wait();
			Airflow.Features.ColorPickerToggle = not Airflow.Features.ColorPickerToggle;
			Airflow.Features:SetColor(config.Default);
			Airflow.Features:OnColorPicker(Airflow.Features.ColorPickerToggle);
			Airflow.Features:SetPosition(UDim2.fromOffset(block.AbsolutePosition.X,block.AbsolutePosition.Y));
			Airflow.Features.Callback = Detector;
		end)

		Airflow:Hover(ColorPickerFrame);

		ElementId += 1;

		local tableback = {
			Edit = function(self , Value)
				PText.Text = Value;
			end,

			SetValue = function(self , value)
				return Detector(value);
			end,

			Visible = function(self , Value)
				ColorPickerFrame.Visible = Value		
			end,

			Destroy = function(self)
				ColorPickerFrame:Destroy();		
			end,

			Signal = __sniperHubConnect(OnChange.Event,function(value)
				if value then
					task.wait(delayTick);

					Airflow:CreateAnimation(ColorPickerFrame,0.7,nil,{
						BackgroundTransparency = 0.800,
					})

					Airflow:CreateAnimation(PText,0.6,nil,{
						TextTransparency = 0.3
					})

					Airflow:CreateAnimation(block,0.7,nil,{
						BackgroundTransparency = 0,
						BackgroundColor3 = config.Default,
					})
				else
					Airflow:CreateAnimation(ColorPickerFrame,0.5,nil,{
						BackgroundTransparency = 1,
					})

					Airflow:CreateAnimation(PText,0.5,nil,{
						TextTransparency = 1
					})

					Airflow:CreateAnimation(block,0.5,nil,{
						BackgroundTransparency = 1,
						BackgroundColor3 = Color3.fromRGB(0,0,0),
					})
				end
			end)
		};

		ElementIDs[ID] = {
			Name = config.Name,
			ID = ID,
			Type = "ColorPicker",
			API = tableback,
			IDCode = "ColorPicker_"..config.Name.."_"..tostring(ID),
		};

		return tableback
	end;

	function elements:AddParagraph(config)
		config = config or {};
		config.Name = config.Name or "Paragraph";
		config.Content = config.Content or nil;

		local ID = ElementId;
		local ParagraphFrame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local PText = Instance.new("TextLabel")
		local SText = Instance.new("TextLabel")

		ParagraphFrame.Name = Airflow:RandomString()
		ParagraphFrame.Parent = element
		ParagraphFrame.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
		ParagraphFrame.BackgroundTransparency = 1
		ParagraphFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ParagraphFrame.BorderSizePixel = 0
		ParagraphFrame.ClipsDescendants = true
		ParagraphFrame.Size = UDim2.new(1, -2, 0, 45)
		ParagraphFrame.ZIndex = 6

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = ParagraphFrame

		PText.Name = Airflow:RandomString()
		PText.Parent = ParagraphFrame
		PText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		PText.BackgroundTransparency = 1.000
		PText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		PText.BorderSizePixel = 0
		PText.Position = UDim2.new(0, 10, 0, 4)
		PText.Size = UDim2.new(1, 50, 0, 20)
		PText.ZIndex = 7
		PText.Font = Enum.Font.GothamMedium
		PText.Text = config.Name
		PText.TextColor3 = Color3.fromRGB(255, 255, 255)
		PText.TextSize = 13.000
		PText.TextTransparency = 1
		PText.TextWrapped = true
		PText.TextXAlignment = Enum.TextXAlignment.Left

		SText.Name = Airflow:RandomString()
		SText.Parent = ParagraphFrame
		SText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		SText.BackgroundTransparency = 1.000
		SText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SText.BorderSizePixel = 0
		SText.Position = UDim2.new(0, 10, 0, 25)
		SText.Size = UDim2.new(1, 50, 1, -25)
		SText.ZIndex = 7
		SText.Font = Enum.Font.GothamMedium
		SText.Text = config.Content or "";
		SText.TextColor3 = Color3.fromRGB(255, 255, 255)
		SText.TextSize = 11.000
		SText.TextTransparency = 1
		SText.TextWrapped = true
		SText.TextXAlignment = Enum.TextXAlignment.Left
		SText.TextYAlignment = Enum.TextYAlignment.Top

		if OnChange:GetAttribute('Value') then
			task.delay(0.5,Airflow.CreateAnimation,Airflow,SText,0.5,nil,{
				TextTransparency = 0.300
			})

			task.delay(0.5,Airflow.CreateAnimation,Airflow,PText,0.5,nil,{
				TextTransparency = 0.200
			})

			task.delay(0.4,Airflow.CreateAnimation,Airflow,ParagraphFrame,0.5,nil,{
				BackgroundTransparency = 0.800,
			})
		end;

		Airflow:Hover(ParagraphFrame);

		local updateScale = function()

			if config.Content or SText.Text:Byte() then
				local SizeY = 27;

				local size = TextService:GetTextSize(SText.Text,SText.TextSize,SText.Font,Vector2.new(math.huge,math.huge));

				SizeY += size.Y;

				Airflow:CreateAnimation(ParagraphFrame,0.4,nil,{
					Size = UDim2.new(1, -2,0, SizeY + 10)
				});
			else
				Airflow:CreateAnimation(ParagraphFrame,0.4,nil,{
					Size = UDim2.new(1, -2,0, 27)
				});
			end;
		end;

		task.delay(0.4,updateScale)

		ElementId += 1;

		local tableback = {
			EditName = function(self , Value)
				PText.Text = Value;
				updateScale();
			end,

			EditContent = function(self , Value)
				SText.Text = Value;
				updateScale();
			end,

			Visible = function(self , Value)
				ParagraphFrame.Visible = Value		
			end,

			Destroy = function(self)
				ParagraphFrame:Destroy();		
			end,

			Signal = __sniperHubConnect(OnChange.Event,function(value)
				if value then
					task.wait(delayTick);

					Airflow:CreateAnimation(ParagraphFrame,0.7,nil,{
						BackgroundTransparency = 0.800,
					})

					Airflow:CreateAnimation(PText,0.6,nil,{
						TextTransparency = 0.200
					})

					Airflow:CreateAnimation(SText,0.7,nil,{
						TextTransparency = 0.300
					})
				else
					Airflow:CreateAnimation(ParagraphFrame,0.5,nil,{
						BackgroundTransparency = 1,
					})

					Airflow:CreateAnimation(PText,0.5,nil,{
						TextTransparency = 1
					})

					Airflow:CreateAnimation(SText,0.5,nil,{
						TextTransparency = 1
					})
				end
			end)
		};

		ElementIDs[ID] = {
			Name = config.Name,
			ID = ID,
			Type = "Paragraph",
			API = tableback,
			IDCode = "Paragraph_"..config.Name.."_"..tostring(ID),
		};

		return tableback;
	end;

	function elements:AddDropdown(config)
		config = config or {};
		config.Name = config.Name or "Dropdown";
		config.Values = config.Values or {};
		config.Default = config.Default or {};
		config.Multi = config.Multi or false;
		config.Callback = config.Callback or function() end;

		local parse = function(value)
			if not value then return 'NONE' end;

			local Out;

			if typeof(value) == 'table' then
				if #value > 0 then
					local x = {};

					for i,v in next , value do
						table.insert(x , tostring(v))
					end;

					Out = table.concat(x,' , ')
				else
					local x = {};

					for i,v in next , value do
						if v == true then

							table.insert(x , tostring(i))
						end			
					end;

					Out = table.concat(x,' , ')
				end;
			else
				Out = tostring(value);
			end;

			return Out;
		end;

		local ID = ElementId;
		local DropdownFrame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local PText = Instance.new("TextLabel")
		local block = Instance.new("Frame")
		local UICorner_2 = Instance.new("UICorner")
		local VText = Instance.new("TextLabel")
		local ImageLabel = Instance.new("ImageLabel")
		local DropdownInner = Instance.new("Frame")
		local UICorner_3 = Instance.new("UICorner")
		local LineV = Instance.new("Frame")
		local ScrollingFrame = Instance.new("ScrollingFrame")
		local UIListLayout = Instance.new("UIListLayout")

		DropdownFrame.Name = Airflow:RandomString()
		DropdownFrame.Parent = element
		DropdownFrame.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
		DropdownFrame.BackgroundTransparency = 1
		DropdownFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		DropdownFrame.BorderSizePixel = 0
		DropdownFrame.Size = UDim2.new(1, -6, 0, 25)
		DropdownFrame.ZIndex = 6

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = DropdownFrame

		PText.Name = Airflow:RandomString()
		PText.Parent = DropdownFrame
		PText.AnchorPoint = Vector2.new(0, 0.5)
		PText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		PText.BackgroundTransparency = 1.000
		PText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		PText.BorderSizePixel = 0
		PText.Position = UDim2.new(0, 10, 0.5, 0)
		PText.Size = UDim2.new(1, 50, 0, 20)
		PText.ZIndex = 7
		PText.Font = Enum.Font.GothamMedium
		PText.Text = config.Name
		PText.TextColor3 = Color3.fromRGB(255, 255, 255)
		PText.TextSize = 13.000
		PText.TextTransparency = 1
		PText.TextWrapped = true
		PText.TextXAlignment = Enum.TextXAlignment.Left


		block.Name = Airflow:RandomString()
		block.Parent = DropdownFrame
		block.AnchorPoint = Vector2.new(1, 0.5)
		block.BackgroundColor3 = Color3.fromRGB(40,40,38)
		block.BackgroundTransparency = 1.000
		block.BorderColor3 = Color3.fromRGB(0, 0, 0)
		block.BorderSizePixel = 0
		block.Position = UDim2.new(1, -10, 0.5, 0)
		block.Size = UDim2.new(0, 65, 0, 30)
		block.ZIndex = 7

		UICorner_2.CornerRadius = UDim.new(0, 2)
		UICorner_2.Parent = block

		VText.Name = Airflow:RandomString()
		VText.Parent = block
		VText.AnchorPoint = Vector2.new(0, 0.5)
		VText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		VText.BackgroundTransparency = 1.000
		VText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		VText.BorderSizePixel = 0
		VText.Position = UDim2.new(0, 7, 0.5, 0)
		VText.Size = UDim2.new(1, -30, 0, 20)
		VText.ZIndex = 7
		VText.Font = Enum.Font.GothamMedium
		VText.Text = parse(config.Default)
		VText.TextColor3 = Color3.fromRGB(255, 255, 255)
		VText.TextSize = 14.000
		VText.TextWrapped = true
		VText.TextXAlignment = Enum.TextXAlignment.Left
		VText.TextTransparency = 1
		VText.TextTruncate = Enum.TextTruncate.SplitWord;

		ImageLabel.Parent = block
		ImageLabel.AnchorPoint = Vector2.new(1, 0.5)
		ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel.BackgroundTransparency = 1.000
		ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel.BorderSizePixel = 0
		ImageLabel.Position = UDim2.new(1, -6, 0.5, 0)
		ImageLabel.Size = UDim2.new(0.5, 0, 0.5, 0)
		ImageLabel.SizeConstraint = Enum.SizeConstraint.RelativeYY
		ImageLabel.ZIndex = 8
		ImageLabel.Image = "rbxassetid://10709790948"
		ImageLabel.ImageTransparency = 1

		DropdownInner.Name = Airflow:RandomString()
		DropdownInner.AnchorPoint = Vector2.new(0.5,0)
		DropdownInner.Parent = block
		DropdownInner.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		DropdownInner.BackgroundTransparency = 0.025
		DropdownInner.BorderColor3 = Color3.fromRGB(0, 0, 0)
		DropdownInner.BorderSizePixel = 0
		DropdownInner.ClipsDescendants = true
		DropdownInner.Position = UDim2.new(0.5, 0, 1, 0)
		DropdownInner.Size = UDim2.new(1, 0, 0, 0)
		DropdownInner.ZIndex = 100
		DropdownInner.Rotation = 0;
		DropdownInner.Active = true

		UICorner_3.CornerRadius = UDim.new(0, 2)
		UICorner_3.Parent = DropdownInner

		LineV.Name = Airflow:RandomString()
		LineV.Parent = DropdownInner
		LineV.BackgroundColor3 = Color3.fromRGB(63, 63, 63)
		LineV.BackgroundTransparency = 0.500
		LineV.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LineV.BorderSizePixel = 0
		LineV.Size = UDim2.new(1, 0, 0, 1)
		LineV.ZIndex = 101

		ScrollingFrame.Parent = DropdownInner
		ScrollingFrame.Active = true
		ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
		ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ScrollingFrame.BackgroundTransparency = 1.000
		ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.ClipsDescendants = true
		ScrollingFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
		ScrollingFrame.Size = UDim2.new(1, -5, 1, -4)
		ScrollingFrame.ZIndex = 104
		ScrollingFrame.ScrollBarThickness = 0

		UIListLayout.Parent = ScrollingFrame
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 6)

		if OnChange:GetAttribute('Value') then
			task.delay(0.5,Airflow.CreateAnimation,Airflow,ImageLabel,0.5,nil,{
				ImageTransparency = 0
			})


			task.delay(0.5,Airflow.CreateAnimation,Airflow,VText,0.5,nil,{
				TextTransparency = 0
			})

			task.delay(0.5,Airflow.CreateAnimation,Airflow,PText,0.5,nil,{
				TextTransparency = 0.300
			})

			task.delay(0.4,Airflow.CreateAnimation,Airflow,DropdownFrame,0.5,nil,{
				BackgroundTransparency = 0.800,
				Size = UDim2.new(1, -2, 0, 35)
			})
		end;

		__sniperHubConnect(UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'),function() 
			ScrollingFrame.CanvasSize = UDim2.fromOffset(0,UIListLayout.AbsoluteContentSize.Y + 2)
		end);

		local IsDefault = function(val)
			if typeof(config.Default) == 'table' then
				if table.find(config.Default,val) or config.Default[val] then
					return true;
				end;
			else
				if config.Default == val then
					return true
				end
			end;
		end;

		local scale = TextService:GetTextSize(VText.Text,VText.TextSize,VText.Font,Vector2.new(math.huge,math.huge));
		local LongestSize = scale.X;

		local refresh = function()
			for i,v in next,  ScrollingFrame:GetChildren() do
				if v:IsA('TextButton') then
					v:Destroy();
				end;
			end;

			if config.Multi then
				local SelectedItems = {};

				for i,v in next , config.Values do
					local InputButton = Instance.new("TextButton")

					InputButton.Name = Airflow:RandomString()
					InputButton.Parent = ScrollingFrame;
					InputButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					InputButton.BackgroundTransparency = 1.000
					InputButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
					InputButton.BorderSizePixel = 0
					InputButton.Size = UDim2.new(1, -3, 0, 20)
					InputButton.ZIndex = 105
					InputButton.Font = Enum.Font.GothamMedium
					InputButton.Text = string.rep(" ",2)..tostring(v)
					InputButton.TextColor3 = Color3.fromRGB(255, 255, 255)
					InputButton.TextSize = 14.000
					InputButton.TextTransparency = 0.5
					InputButton.TextXAlignment = Enum.TextXAlignment.Left

					if IsDefault(v) then
						InputButton.TextTransparency = 0;
						SelectedItems[v] = true;
					end;

					local scale = TextService:GetTextSize(InputButton.Text,InputButton.TextSize,InputButton.Font,Vector2.new(math.huge,math.huge));

					if scale.X > LongestSize then
						LongestSize = scale.X;
					end;

					__sniperHubConnect(InputButton.MouseButton1Click,function()
						SelectedItems[v] = not SelectedItems[v];

						if SelectedItems[v] then
							InputButton.TextTransparency = 0;
						else
							InputButton.TextTransparency = 0.5;
						end;

						config.Default = SelectedItems;
						VText.Text = parse(SelectedItems)

						ElementConfigs["Dropdown_"..config.Name.."_"..tostring(ID)] = {
							Value = SelectedItems,
						};

						config.Callback(SelectedItems)
					end)
				end;
			else
				local SelectedItem;
				for i,v in next , config.Values do
					local InputButton = Instance.new("TextButton")

					InputButton.Name = Airflow:RandomString()
					InputButton.Parent = ScrollingFrame;
					InputButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					InputButton.BackgroundTransparency = 1.000
					InputButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
					InputButton.BorderSizePixel = 0
					InputButton.Size = UDim2.new(1,-3, 0, 15)
					InputButton.ZIndex = 105
					InputButton.Font = Enum.Font.GothamMedium
					InputButton.Text = string.rep(" ",2)..tostring(v)
					InputButton.TextColor3 = Color3.fromRGB(255, 255, 255)
					InputButton.TextSize = 14.000
					InputButton.TextTransparency = 0.5
					InputButton.TextXAlignment = Enum.TextXAlignment.Left


					if v == config.Default then
						InputButton.TextTransparency = 0;
						SelectedItem = InputButton;
					end;

					local scale = TextService:GetTextSize(InputButton.Text,InputButton.TextSize,InputButton.Font,Vector2.new(math.huge,math.huge));

					if scale.X > LongestSize then
						LongestSize = scale.X;
					end;

					__sniperHubConnect(InputButton.MouseButton1Click,function()
						if SelectedItem then
							SelectedItem.TextTransparency = 0.5;
						end;

						InputButton.TextTransparency = 0;
						SelectedItem = InputButton;

						VText.Text = parse(v)
						config.Default = v;

						ElementConfigs["Dropdown_"..config.Name.."_"..tostring(ID)] = {
							Value = v,
						};

						config.Callback(v)
					end)
				end;
			end;
		end;

		local UpdateValueText = function()
			local scale = TextService:GetTextSize(VText.Text,VText.TextSize,VText.Font,Vector2.new(math.huge,math.huge));

			Airflow:CreateAnimation(VText,0.65,nil,{
				Position = UDim2.new(0, 23, 0.5, 0),
				Size = UDim2.new(1, -45,0, 20)
			})
		end;

		ElementConfigs["Dropdown_"..config.Name.."_"..tostring(ID)] = {
			Value = config.Default,
		};

		refresh();

		local ToggleValue = false;

		local Change = function(Value)
			ToggleValue = Value;
			local scale = TextService:GetTextSize(VText.Text,VText.TextSize,VText.Font,Vector2.new(math.huge,math.huge));

			local NameScale = TextService:GetTextSize(PText.Text,PText.TextSize,PText.Font,Vector2.new(math.huge,math.huge));

			local MaxSize = (200 - NameScale.X) + DropdownFrame.AbsoluteSize.X / 10;

			if Value then
				local TargetScale = (scale.X > LongestSize and scale.X) or LongestSize;

				Airflow:CreateAnimation(block,0.35,nil,{
					BackgroundTransparency = 0.5,
					Size = UDim2.new(0, math.clamp((TargetScale + 15) + 37,75,MaxSize),0, 30)
				})

				Airflow:CreateAnimation(DropdownInner,0.5,nil,{
					Size = UDim2.new(0,math.clamp((TargetScale + 15) + 37,75,MaxSize),0,math.min(UIListLayout.AbsoluteContentSize.Y + 11,150))
				})

				Airflow:CreateAnimation(ScrollingFrame,0.5,nil,{
					Position = UDim2.new(0.5, 0, 0.5, 0)
				})

				Airflow:CreateAnimation(ImageLabel,0.4,nil,{
					Rotation = -180
				})

				Airflow:CreateAnimation(VText,0.65,nil,{
					Position = UDim2.new(0, 7, 0.5, 0),
					Size = UDim2.new(1, -30, 0, 20)
				})

				DropdownInner.Rotation = 0;
			else
				DropdownInner.Rotation = 0;

				Airflow:CreateAnimation(ScrollingFrame,0.5,nil,{
					Position = UDim2.new(0.65, 0, 0.5, 0)
				})

				Airflow:CreateAnimation(ImageLabel,0.4,nil,{
					Rotation = 0
				})

				Airflow:CreateAnimation(block,0.75,nil,{
					BackgroundTransparency = 1,
					Size = UDim2.new(0, math.clamp((scale.X + 15) + 37,75,MaxSize),0, 30)
				})

				Airflow:CreateAnimation(DropdownInner,0.4,nil,{
					Size = UDim2.new(0, math.clamp((scale.X + 15) + 37,75,MaxSize),0, 0)
				})

				UpdateValueText();
			end;
		end;

		__sniperHubConnect(UserInputService.InputBegan,function(sts)
			if sts.UserInputType == Enum.UserInputType.MouseButton1 or sts.UserInputType == Enum.UserInputType.Touch then
				if not Airflow:IsMouseOverFrame(DropdownFrame) and not Airflow:IsMouseOverFrame(DropdownInner) then
					Change(false)
				end;
			end
		end)

		Airflow:NewInput(DropdownFrame,function()
			refresh();

			ToggleValue = not ToggleValue;
			Change(ToggleValue)
		end);

		Airflow:Hover(DropdownFrame);

		Change(false);

		UpdateValueText();

		ElementId += 1;

		local tableback = {
			Edit = function(self , Value)
				PText.Text = Value;
			end,

			SetValues = function(self , Value)
				config.Values = Value;
			end,

			SetDefault = function(self , Value)
				config.Default = Value;
				VText.Text = parse(Value);

				ElementConfigs["Dropdown_"..config.Name.."_"..tostring(ID)] = {
					Value = Value,
				};

				Change(ToggleValue);

				config.Callback(Value)
			end,

			Visible = function(self , Value)
				DropdownFrame.Visible = Value		
			end,

			Destroy = function(self)
				DropdownFrame:Destroy();		
			end,

			Signal = __sniperHubConnect(OnChange.Event,function(value)
				if value then
					task.wait(delayTick);

					Airflow:CreateAnimation(DropdownFrame,0.7,nil,{
						BackgroundTransparency = 0.800,
						Size = UDim2.new(1, -2, 0, 35)
					})

					Airflow:CreateAnimation(PText,0.6,nil,{
						TextTransparency = 0.300
					})

					Airflow:CreateAnimation(VText,0.7,nil,{
						TextTransparency = 0
					})

					Airflow:CreateAnimation(ImageLabel,0.7,nil,{
						ImageTransparency = 0
					})
				else
					Airflow:CreateAnimation(DropdownFrame,0.5,nil,{
						BackgroundTransparency = 1,
						Size = UDim2.new(1, -6, 0, 35)
					})

					Airflow:CreateAnimation(PText,0.5,nil,{
						TextTransparency = 1
					})

					Airflow:CreateAnimation(VText,0.5,nil,{
						TextTransparency = 1
					})

					Airflow:CreateAnimation(ImageLabel,0.5,nil,{
						ImageTransparency = 1
					})
				end
			end)
		};

		ElementIDs[ID] = {
			Name = config.Name,
			ID = ID,
			Type = "Dropdown",
			API = tableback,
			IDCode = "Dropdown_"..config.Name.."_"..tostring(ID),
		};

		return tableback;
	end;

	function elements:GetElementFromKey(key)
		local _V = string.split(key,'_');

		local ID = _V[#_V];

		return ElementIDs[ID] or ElementIDs[tostring(ID)] or (function()
			for i,v in next , ElementIDs do
				if v.IDCode == key then
					return v;
				end;
			end;
		end)();
	end;

    function elements:AddWeaponPreview()
        local holder=Instance.new("Frame")
        holder.Name="WeaponPreview"; holder.BackgroundTransparency=1
        holder.Size=UDim2.new(1,0,0,245); holder.Parent=element
        local viewport=Instance.new("ViewportFrame")
        viewport.BackgroundTransparency=1; viewport.BorderSizePixel=0
        viewport.Size=UDim2.new(1,-8,1,-25); viewport.Position=UDim2.fromOffset(4,0)
        viewport.Ambient=Color3.fromRGB(185,185,195); viewport.LightColor=Color3.new(1,1,1)
        viewport.LightDirection=Vector3.new(-1,-1,-1); viewport.ZIndex=7; viewport.Parent=holder
        local world=Instance.new("WorldModel"); world.Parent=viewport
        local camera=Instance.new("Camera"); camera.FieldOfView=22; camera.Parent=viewport
        viewport.CurrentCamera=camera
        local status=Instance.new("TextLabel")
        status.BackgroundTransparency=1; status.TextColor3=Color3.fromRGB(200,200,205)
        status.Size=UDim2.new(1,0,0,23); status.Position=UDim2.new(0,0,1,-23)
        status.TextSize=11; status.Font=Enum.Font.Gotham; status.TextWrapped=true
        status.Text="Loading weapon model..."; status.ZIndex=7; status.Parent=holder
        return {viewport=viewport,world=world,camera=camera,status=status}
    end

	function elements:GetConfigs()
		return ElementConfigs;
	end;

	function elements:GetElementFromId(id)
		return ElementIDs[id];
	end;

	function elements:GetInfo()
		return ElementIDs;
	end;

	return elements;
end;

function Airflow:Init(config)
	config = config or {};
	config.Name = config.Name or "airflow";
	config.Logo = config.Logo or Airflow.Config.Logo;
	config.Scale = config.Scale or Airflow.Config.Scale;
	config.Hightlight = config.Highlight or config.Hightlight or Airflow.Config.Hightlight;
	config.Keybind = config.Keybind or Airflow.Config.Keybind;
	config.Resizable = config.Resizable or Airflow.Config.Resizable;
	config.UnlockMouse = config.UnlockMouse or Airflow.Config.UnlockMouse;
	config.IconSize = config.IconSize or Airflow.Config.IconSize;
	config.Version = config.Version or "1.0";

	local Response = {
		TabElements = {};
		OpenedTab = nil;
		Toggle = true,
		Hightlight = config.Hightlight,
		FirstToggle = true;
		UnlockMouse = config.UnlockMouse;
		TabConfig = {};
        ModalButtons = {};
	};

	local AirflowWindow = Instance.new("ScreenGui")
	local WindowFrame = Instance.new("Frame")
	local UICorner = Instance.new("UICorner")
	local MainFrame = Instance.new("Frame")
	local TabElements = Instance.new("Frame")
	local TabInputs = Instance.new("Frame")
	local ListInputs = Instance.new("ScrollingFrame")
	local UIListLayout = Instance.new("UIListLayout")
	local LineH = Instance.new("Frame")
	local LineV = Instance.new("Frame")
	local UIStroke = Instance.new("UIStroke")
	local UIGradient = Instance.new("UIGradient")
	local Headers = Instance.new("Frame")
	local UIListLayout_2 = Instance.new("UIListLayout")
	local Icon = Instance.new("ImageLabel")
	local UICorner_2 = Instance.new("UICorner")
	local windowName = Instance.new("TextLabel")
	local static = Instance.new("ImageLabel")

	__sniperHubConnect(WindowFrame:GetPropertyChangedSignal('BackgroundTransparency'),function()
		if Response.Toggle and WindowFrame.BackgroundTransparency < 0.9 then
			WindowFrame.Visible = true
		else
			WindowFrame.Visible = false
		end;
	end)

	local ToggleWindow = function(value)
		if value then
			if config.Resizable then
				Airflow:CreateAnimation(WindowFrame,0.5,nil,{
					Position = UDim2.new(0,WindowFrame.Position.X.Offset - 25,0,WindowFrame.Position.Y.Offset - 25)
				})
			end;

			Airflow:CreateAnimation(WindowFrame,0.5,nil,{
				Size = config.Scale;
				BackgroundTransparency = 0.600;
			})

			Airflow:CreateAnimation(MainFrame,0.45,nil,{
				BackgroundTransparency = 0.3;
			})

			Airflow:CreateAnimation(LineH,0.45,nil,{
				BackgroundTransparency = 0.5;
			})

			Airflow:CreateAnimation(LineV,0.45,nil,{
				BackgroundTransparency = 0.5;
			})

			Airflow:CreateAnimation(UIStroke,0.45,nil,{
				Transparency = 0.570;
			})

			Airflow:CreateAnimation(Icon,0.7,nil,{
				ImageTransparency = 0;
			})

			Airflow:CreateAnimation(static,0.45,nil,{
				ImageTransparency = 0.95;
			})

			Airflow:CreateAnimation(TabInputs,0.45,nil,{
				Position = UDim2.new(0,0,0,0)
			})

			Airflow:CreateAnimation(windowName,0.7,nil,{
				TextTransparency = 0.4;
			})

			if Response.OpenedTab then
				Response.OpenedTab(true)
			end;
		else
			for i,ChaValue in next,Response.TabElements do
				ChaValue(false);
			end;

			if config.Resizable then
				Airflow:CreateAnimation(WindowFrame,0.5,nil,{
					Position = UDim2.new(0,WindowFrame.Position.X.Offset + 25,0,WindowFrame.Position.Y.Offset + 25)
				})
			end;

			Airflow:CreateAnimation(WindowFrame,0.5,nil,{
				Size = UDim2.new(config.Scale.X.Scale,config.Scale.X.Offset - 50,config.Scale.Y.Scale,config.Scale.Y.Offset - 50);
				BackgroundTransparency = 1;
			})

			Airflow:CreateAnimation(MainFrame,0.45,nil,{
				BackgroundTransparency = 1;
			})

			Airflow:CreateAnimation(LineH,0.45,nil,{
				BackgroundTransparency = 1;
			})

			Airflow:CreateAnimation(LineV,0.45,nil,{
				BackgroundTransparency = 1;
			})

			Airflow:CreateAnimation(UIStroke,0.45,nil,{
				Transparency = 1;
			})

			Airflow:CreateAnimation(Icon,0.45,nil,{
				ImageTransparency = 1;
			})

			Airflow:CreateAnimation(static,0.45,nil,{
				ImageTransparency = 1;
			})

			Airflow:CreateAnimation(windowName,0.45,nil,{
				TextTransparency = 1;
			})

			Airflow:CreateAnimation(TabInputs,0.45,nil,{
				Position = UDim2.fromOffset(-155,0)
			})

			if Response.FirstToggle then
				Response.FirstToggle = false;
				Airflow:Notify({
					Title = "Keybind",
					Content = "press "..tostring(typeof(config.Keybind) == "string" and config.Keybind or config.Keybind.Name).." to open/close ui"
				})
			end
		end;
	end;

	task.delay(0.5,function()
		if Airflow.Features.ColorPickerRoot then
			Airflow.Features.ColorPickerRoot.Parent = AirflowWindow;
		end;
	end)

	AirflowWindow.Name = ".Airflow="..Airflow:RandomString()
	AirflowWindow.DisplayOrder = 2147483001; AirflowWindow.Parent = CoreGui; table.insert(airflowWindows, AirflowWindow);
	AirflowWindow.ResetOnSpawn = false
	AirflowWindow.IgnoreGuiInset = true;
	AirflowWindow.ZIndexBehavior = Enum.ZIndexBehavior.Global;

	protect_gui(AirflowWindow);
	Airflow:Blur(WindowFrame);

	WindowFrame.Active = true;
	WindowFrame.Name = Airflow:RandomString()
	WindowFrame.Parent = AirflowWindow; WindowFrame.Active = true;
	WindowFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	WindowFrame.BackgroundColor3 = Color3.fromRGB(166, 166, 166)
	WindowFrame.BackgroundTransparency = 1
	WindowFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	WindowFrame.BorderSizePixel = 0
	WindowFrame.ClipsDescendants = true
	WindowFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	WindowFrame.Size = UDim2.new(config.Scale.X.Scale,config.Scale.X.Offset - 50,config.Scale.Y.Scale,config.Scale.Y.Offset - 50);

	UICorner.CornerRadius = UDim.new(0, 2)
	UICorner.Parent = WindowFrame

	MainFrame.Name = Airflow:RandomString()
	MainFrame.Parent = WindowFrame
	MainFrame.AnchorPoint = Vector2.new(0, 1)
	MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
	MainFrame.BackgroundTransparency = 1
	MainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	MainFrame.BorderSizePixel = 0
	MainFrame.ClipsDescendants = true
	MainFrame.Position = UDim2.new(0, 0, 1, 0)
	MainFrame.Size = UDim2.new(1, 0, 1, -40)
	MainFrame.ZIndex = 2

	TabElements.Name = Airflow:RandomString()
	TabElements.Parent = MainFrame
	TabElements.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TabElements.BackgroundTransparency = 1.000
	TabElements.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TabElements.BorderSizePixel = 0
	TabElements.Position = UDim2.new(0, 155, 0, 0)
	TabElements.Size = UDim2.new(1, -155, 1, 0)
	TabElements.ZIndex = 5

	TabInputs.Name = Airflow:RandomString()
	TabInputs.Parent = MainFrame
	TabInputs.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TabInputs.BackgroundTransparency = 1.000
	TabInputs.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TabInputs.BorderSizePixel = 0
	TabInputs.ClipsDescendants = true
	TabInputs.Position = UDim2.fromOffset(-155,0)
	TabInputs.Size = UDim2.new(0, 155, 1, 0)
	TabInputs.ZIndex = 5

	ListInputs.Name = Airflow:RandomString()
	ListInputs.Parent = TabInputs
	ListInputs.Active = true
	ListInputs.AnchorPoint = Vector2.new(0.5, 0.5)
	ListInputs.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ListInputs.BackgroundTransparency = 1.000
	ListInputs.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ListInputs.BorderSizePixel = 0
	ListInputs.ClipsDescendants = false
	ListInputs.Position = UDim2.new(0.5, 0, 0.5, 0)
	ListInputs.Size = UDim2.new(1, -5, 1, -10)
	ListInputs.ZIndex = 6
	ListInputs.ScrollBarThickness = 0

	UIListLayout.Parent = ListInputs
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 5)

	__sniperHubConnect(UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'),function()
		ListInputs.CanvasSize = UDim2.fromOffset(0,UIListLayout.AbsoluteContentSize.Y + 5)
	end)

	LineH.Name = Airflow:RandomString()
	LineH.Parent = MainFrame
	LineH.BackgroundColor3 = Color3.fromRGB(63, 63, 63)
	LineH.BackgroundTransparency = 1
	LineH.BorderColor3 = Color3.fromRGB(0, 0, 0)
	LineH.BorderSizePixel = 0
	LineH.Position = UDim2.new(0, 155, 0, 0)
	LineH.Size = UDim2.new(0, 1, 1, 0)
	LineH.ZIndex = 5

	LineV.Name = Airflow:RandomString()
	LineV.Parent = MainFrame
	LineV.BackgroundColor3 = Color3.fromRGB(63, 63, 63)
	LineV.BackgroundTransparency = 1
	LineV.BorderColor3 = Color3.fromRGB(0, 0, 0)
	LineV.BorderSizePixel = 0
	LineV.Size = UDim2.new(1, 0, 0, 1)
	LineV.ZIndex = 5

	UIStroke.Transparency = 1
	UIStroke.Color = Color3.fromRGB(255, 255, 255)
	UIStroke.Parent = WindowFrame

	UIGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0.00, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.499, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(177, 177, 177)), ColorSequenceKeypoint.new(1.00, Color3.fromRGB(177, 177, 177))}
	UIGradient.Rotation = -90;
	UIGradient.Parent = UIStroke;
	UIGradient.Offset = Vector2.new(0,-((MainFrame.AbsoluteSize.Y / WindowFrame.AbsoluteSize.Y) / 2.15));

	__sniperHubConnect(MainFrame:GetPropertyChangedSignal('Size'),function()
		UIGradient.Offset = Vector2.new(0,-((MainFrame.AbsoluteSize.Y / WindowFrame.AbsoluteSize.Y) / 2.15));
	end);

	Headers.Name = Airflow:RandomString()
	Headers.Parent = WindowFrame
	Headers.AnchorPoint = Vector2.new(0.5, 0)
	Headers.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Headers.BackgroundTransparency = 1.000
	Headers.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Headers.BorderSizePixel = 0
	Headers.Position = UDim2.new(0.5, 0, 0, 5)
	Headers.Size = UDim2.new(1, -15, 0, 30)
	Headers.ZIndex = 3

	UIListLayout_2.Parent = Headers
	UIListLayout_2.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout_2.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout_2.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout_2.Padding = UDim.new(0, 3)

	Icon.Name = Airflow:RandomString()
	Icon.Parent = Headers
	Icon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Icon.BackgroundTransparency = 1.000
	Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Icon.BorderSizePixel = 0
	Icon.Size = UDim2.new(0, config.IconSize, 0, config.IconSize)
	Icon.ZIndex = 5
	Icon.Image = config.Logo;
	Icon.ImageTransparency = 1

	UICorner_2.CornerRadius = UDim.new(1, 0)
	UICorner_2.Parent = Icon

	windowName.Name = Airflow:RandomString()
	windowName.Parent = Headers
	windowName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	windowName.BackgroundTransparency = 1.000
	windowName.BorderColor3 = Color3.fromRGB(0, 0, 0)
	windowName.BorderSizePixel = 0
	windowName.Size = UDim2.new(0, 50, 0, 20)
	windowName.Font = Enum.Font.GothamMedium
	windowName.Text = config.Name;
	windowName.TextColor3 = Color3.fromRGB(255, 255, 255)
	windowName.TextSize = 15.000
	windowName.TextTransparency = 1

	static.Name = Airflow:RandomString()
	static.Parent = WindowFrame
	static.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	static.BackgroundTransparency = 1.000
	static.BorderColor3 = Color3.fromRGB(0, 0, 0)
	static.BorderSizePixel = 0
	static.Size = UDim2.new(1, 0, 1, 0)
	static.ZIndex = -10
	static.Image = "rbxassetid://9579075682"
	static.ImageTransparency = 1
	static.ScaleType = Enum.ScaleType.Crop

    function Response:SetVisible(value)
        Response.Toggle=value==true
        for _,button in ipairs(Response.ModalButtons) do button.Modal=Response.Toggle and Response.UnlockMouse end
        if not Response.Toggle then WindowFrame.Visible=false end
        ToggleWindow(Response.Toggle)
    end

	function Response:Update()
		local WindowNameSize = TextService:GetTextSize(windowName.Text,windowName.TextSize,windowName.Font,Vector2.new(math.huge,math.huge));

		windowName.Size = UDim2.new(0, WindowNameSize.X + 4, 0, 20)
	end;

	function Response:GetTabFromKey(key)
		for i,v in next , Response.TabConfig do
			if (v.Name.."_"..tostring(v.ID)) == key then
				return v;
			end;
		end;
	end;

	function Response:GetConfigs()
		local process = {};

		for i,v in next , Response.TabConfig do
			process[v.Name.."_"..tostring(v.ID)] = v:GetConfigs();
		end;

		process.VERSION = config.Version;

		return process;
	end;

	function Response:DrawTab(config) : Tab
		config = config or {};
		config.Name = config.Name or "Tab";
		config.Icon = config.Icon or "book";

		-- Button --
		local InputElement = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local Icon = Instance.new("ImageLabel")
		local UICorner_2 = Instance.new("UICorner")
		local PText = Instance.new("TextLabel")
		local hightlight = Instance.new("Frame")

		InputElement.Name = Airflow:RandomString()
		InputElement.Parent = config.ParentGroup and config.ParentGroup.ChildList or ListInputs;
        InputElement.LayoutOrder=config.Order or 0;
		InputElement.BackgroundColor3 = Color3.fromRGB(91, 91, 91)
		InputElement.BackgroundTransparency = 1
		InputElement.BorderColor3 = Color3.fromRGB(0, 0, 0)
		InputElement.BorderSizePixel = 0
		InputElement.ClipsDescendants = true
		InputElement.Size = UDim2.new(1, 0, 0, 40)
		InputElement.ZIndex = 6

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = InputElement

		Icon.Name = Airflow:RandomString()
		Icon.Parent = InputElement
		Icon.AnchorPoint = Vector2.new(0, 0.5)
		Icon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Icon.BackgroundTransparency = 1.000
		Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Icon.BorderSizePixel = 0
		Icon.Position = UDim2.new(0, 5, 0.5, 0)
		Icon.Size = UDim2.new(0, 19, 0, 19)
		Icon.ZIndex = 7
		Icon.Image = Airflow:GetIcon(config.Icon);

		UICorner_2.CornerRadius = UDim.new(1, 0)
		UICorner_2.Parent = Icon

		PText.Name = Airflow:RandomString()
		PText.Parent = InputElement
		PText.AnchorPoint = Vector2.new(0, 0.5)
		PText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		PText.BackgroundTransparency = 1.000
		PText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		PText.BorderSizePixel = 0
		PText.Position = UDim2.new(0, 30, 0.5, 0)
		PText.Size = UDim2.new(1, 50, 0, 20)
		PText.ZIndex = 7
		PText.Font = Enum.Font.GothamMedium
		PText.Text = config.Name;
		PText.TextColor3 = Color3.fromRGB(255, 255, 255)
		PText.TextSize = 13.000
		PText.TextWrapped = true
		PText.TextXAlignment = Enum.TextXAlignment.Left

		hightlight.Name = Airflow:RandomString()
		hightlight.Parent = InputElement
		hightlight.AnchorPoint = Vector2.new(1, 0.5)
		hightlight.BackgroundColor3 = Response.Hightlight
		hightlight.BorderColor3 = Color3.fromRGB(0, 0, 0)
		hightlight.BorderSizePixel = 0
		hightlight.Position = UDim2.new(1, 0, 0.5, 0)
		hightlight.Size = UDim2.new(0, 2, 1, 0)
		hightlight.ZIndex = 8

		-- Main Frame --
		local ListElemants = Instance.new("Frame")
		local ListLeft = Instance.new("ScrollingFrame")
		local UIListLayout = Instance.new("UIListLayout")
		local ListRight = Instance.new("ScrollingFrame")
		local UIListLayout_2 = Instance.new("UIListLayout")

		ListElemants.Name = Airflow:RandomString()
		ListElemants.Parent = TabElements;
		ListElemants.AnchorPoint = Vector2.new(0.5, 0.5)
		ListElemants.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ListElemants.BackgroundTransparency = 1.000
		ListElemants.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ListElemants.BorderSizePixel = 0
		ListElemants.Position = UDim2.new(0.5, 0, 0.5, 0)
		ListElemants.Size = UDim2.new(1, -5, 1, -8)
		ListElemants.ZIndex = 6

		ListLeft.Name = Airflow:RandomString()
		ListLeft.Parent = ListElemants
		ListLeft.Active = true
		ListLeft.AnchorPoint = Vector2.new(0.5, 0.5)
		ListLeft.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ListLeft.BackgroundTransparency = 1.000
		ListLeft.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ListLeft.BorderSizePixel = 0
		ListLeft.ClipsDescendants = false
		ListLeft.Position = UDim2.new(0.25, 0, 0.5, 0)
		ListLeft.Size = UDim2.new(0.5, -5, 1, -8)
		ListLeft.ZIndex = 6
		ListLeft.ScrollBarThickness = 0

		UIListLayout.Parent = ListLeft
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 5)
		__sniperHubConnect(UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'),function()
			ListLeft.CanvasSize = UDim2.fromOffset(0,UIListLayout.AbsoluteContentSize.Y + 5)
		end)

		ListRight.Name = Airflow:RandomString()
		ListRight.Parent = ListElemants
		ListRight.Active = true
		ListRight.AnchorPoint = Vector2.new(0.5, 0.5)
		ListRight.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ListRight.BackgroundTransparency = 1.000
		ListRight.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ListRight.BorderSizePixel = 0
		ListRight.ClipsDescendants = false
		ListRight.Position = UDim2.new(0.75, 0, 0.5, 0)
		ListRight.Size = UDim2.new(0.5, -5, 1, -8)
		ListRight.ZIndex = 6
		ListRight.ScrollBarThickness = 0

		UIListLayout_2.Parent = ListRight
		UIListLayout_2.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout_2.Padding = UDim.new(0, 5)
		__sniperHubConnect(UIListLayout_2:GetPropertyChangedSignal('AbsoluteContentSize'),function()
			ListRight.CanvasSize = UDim2.fromOffset(0,UIListLayout_2.AbsoluteContentSize.Y + 5)
		end)

		__sniperHubConnect(ListElemants:GetPropertyChangedSignal('Position'),function()
			if ListElemants.Position.Y.Scale >= 0.6 then
				ListElemants.Visible = false;
			else
				ListElemants.Visible = true;
			end;
		end)

		local DisabledText = Instance.new("TextLabel")

		DisabledText.Parent = ListElemants
		DisabledText.AnchorPoint = Vector2.new(0.5, 0.5)
		DisabledText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		DisabledText.BackgroundTransparency = 1.000
		DisabledText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		DisabledText.BorderSizePixel = 0
		DisabledText.Position = UDim2.new(0.5, 0, 0.5, 0)
		DisabledText.Size = UDim2.new(1, 0, 1, 0)
		DisabledText.ZIndex = 5
		DisabledText.Font = Enum.Font.GothamMedium
		DisabledText.Text = ""
		DisabledText.TextColor3 = Color3.fromRGB(255, 255, 255)
		DisabledText.TextSize = 15.000
		DisabledText.TextTransparency = 1
		DisabledText.TextWrapped = true

		-- Interface --

		local Bindable = Instance.new('BindableEvent',InputElement);

		local LeftElements = Airflow:Elements(ListLeft,Bindable,Response,"Section_"..config.Name.."_"..config.Name.."_"..tostring(#Response.TabElements).."_LEFT");
		local RightElements = Airflow:Elements(ListLeft,Bindable,Response,"Section_"..config.Name.."_"..config.Name.."_"..tostring(#Response.TabElements).."_RIGHT");
		local TabTable = {
			Left = LeftElements,
			Right = RightElements,
			Disabled = false,
			Name = config.Name,
			Sections = {},
			ID = #Response.TabElements,
		};

        if config.IsGroup then
            local outer=Instance.new("Frame")
            outer.Name="VisualsGroup"; outer.BackgroundTransparency=1; outer.BorderSizePixel=0
            outer.Size=UDim2.new(1,0,0,40); outer.ClipsDescendants=true
            outer.Parent=ListInputs
            InputElement.Parent=outer
            InputElement.Size=UDim2.new(1,0,0,40)
            local children=Instance.new("Frame")
            children.Name="Subtabs"; children.BackgroundTransparency=1; children.BorderSizePixel=0
            children.Position=UDim2.fromOffset(0,45); children.Size=UDim2.new(1,0,0,0)
            children.Parent=outer; children.Visible=false
            local layout=Instance.new("UIListLayout")
            layout.SortOrder=Enum.SortOrder.LayoutOrder; layout.Padding=UDim.new(0,3); layout.Parent=children
            local arrow=Instance.new("ImageLabel")
            arrow.BackgroundTransparency=1; arrow.Size=UDim2.fromOffset(16,16)
            arrow.Position=UDim2.new(1,-23,0,12); arrow.ZIndex=9
            arrow.Image=Airflow:GetIcon("chevron-down"); arrow.Rotation=-90; arrow.Parent=InputElement
            PText.Size=UDim2.new(1,-55,0,20)
            local expanded=false
            local function resize()
                children.Size=UDim2.new(1,0,0,layout.AbsoluteContentSize.Y)
                Airflow:CreateAnimation(outer,.2,Enum.EasingStyle.Quint,{
                    Size=UDim2.new(1,0,0,expanded and layout.AbsoluteContentSize.Y+45 or 40)
                })
            end
            function TabTable:SetExpanded(value)
                expanded=value; children.Visible=value
                Airflow:CreateAnimation(arrow,.2,nil,{Rotation=value and 0 or -90})
                resize()
            end
            TabTable.ChildList=children
            TabTable.ToggleGroup=function() TabTable:SetExpanded(not expanded) end
            __sniperHubConnect(layout:GetPropertyChangedSignal("AbsoluteContentSize"),resize)
        elseif config.ParentGroup then
            Icon.Position=UDim2.new(0,15,.5,0)
            Icon.Size=UDim2.fromOffset(16,16)
            PText.Position=UDim2.new(0,38,.5,0)
            PText.Size=UDim2.new(1,-42,0,20)
            PText.TextSize=12
            InputElement.Size=UDim2.new(1,0,0,33)
        end

		local ElementId = 1;

		local ChangeValue = function(value)
            TabTable.Selected=value
			if TabTable.Disabled then
				ListLeft.Visible = false;
				ListRight.Visible = false;
			else
				ListLeft.Visible = true;
				ListRight.Visible = true;
			end;

			if value then

				Airflow:CreateAnimation(hightlight,0.4,nil,{
					BackgroundTransparency = 0
				});

				Airflow:CreateAnimation(InputElement,0.4,nil,{
					BackgroundTransparency = 0.8
				});

				Airflow:CreateAnimation(PText,0.4,nil,{
					TextTransparency = 0
				});

				Airflow:CreateAnimation(Icon,0.4,nil,{
					ImageTransparency = 0
				});

				Airflow:CreateAnimation(ListElemants,0.35,nil,{
					Position = UDim2.new(0.5, 0, 0.5, 0)
				})

				if Bindable:GetAttribute('Value') ~= value and not TabTable.Disabled then
					Bindable:Fire(true);
					Bindable:SetAttribute('Value',value);
				end;

				if TabTable.Disabled then
					Airflow:CreateAnimation(DisabledText,0.5,nil,{
						TextTransparency = 0.75
					})
				end;
			else
				if Bindable:GetAttribute('Value') ~= value and not TabTable.Disabled then
					Bindable:Fire(false);
					Bindable:SetAttribute('Value',value)
				end;

				if TabTable.Disabled then
					Airflow:CreateAnimation(DisabledText,0.35,nil,{
						TextTransparency = 1
					})
				end;

				Airflow:CreateAnimation(ListElemants,0.35,nil,{
					Position = UDim2.new(0.5, 0, 0.65, 0)
				})

				Airflow:CreateAnimation(InputElement,0.4,nil,{
					BackgroundTransparency = 1
				});

				Airflow:CreateAnimation(hightlight,0.4,nil,{
					BackgroundTransparency = 1
				});

				Airflow:CreateAnimation(PText,0.4,nil,{
					TextTransparency = 0.3
				});

				Airflow:CreateAnimation(Icon,0.4,nil,{
					ImageTransparency = 0.3
				});
			end;
		end;

		if not Response.TabElements[1] then
			Response.OpenedTab = ChangeValue;
			ChangeValue(true);
		else
			ChangeValue(false);
			ListElemants.Visible = false;
			task.delay(0.5,Bindable.Fire,Bindable,false)
		end;

		__sniperHubConnect(InputElement.MouseEnter,function()
			if Response.OpenedTab ~= ChangeValue then
				Airflow:CreateAnimation(InputElement,0.4,nil,{
					BackgroundTransparency = 0.85
				});
			else
				Airflow:CreateAnimation(InputElement,0.4,nil,{
					BackgroundTransparency = 0.8
				});
			end;
		end);

		__sniperHubConnect(InputElement.MouseLeave,function()
			if Response.OpenedTab ~= ChangeValue then
				Airflow:CreateAnimation(InputElement,0.4,nil,{
					BackgroundTransparency = 1
				});
			else
				Airflow:CreateAnimation(InputElement,0.4,nil,{
					BackgroundTransparency = 0.8
				});
			end;
		end);

		table.insert(Response.TabElements,ChangeValue);

		local Button = Airflow:NewInput(InputElement,function()
            if config.IsGroup then TabTable.ToggleGroup(); return end
			for i,ChaValue in next,Response.TabElements do
				if ChaValue == ChangeValue then
					Response.OpenedTab = ChaValue;
					ChaValue(true);
				else
					ChaValue(false);
				end;
			end;
		end);

		Button.Modal = Response.Toggle and Response.UnlockMouse;
        table.insert(Response.ModalButtons,Button);

		function TabTable:Disable(value,reason)
			TabTable.Disabled = value;
			DisabledText.Text = tostring(reason or "");
		end;

		function TabTable:AddSection(config)
			config = config or {};
			config.Name = config.Name or "Section";
			config.Position = config.Position or "left";

			local collapsed = config.Collapsible == true
			local Section = Instance.new("Frame")
			local LabelFrame = Instance.new(config.Collapsible and "TextButton" or "TextLabel")
			local UIListLayout = Instance.new("UIListLayout")

			Section.Name = Airflow:RandomString()
			Section.Parent = (string.lower(config.Position) == "left" and ListLeft) or ListRight;
			Section.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Section.BackgroundTransparency = 1.000
			Section.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Section.BorderSizePixel = 0
			Section.ClipsDescendants = true
			Section.Size = UDim2.new(1, 0, 0, 150)

			LabelFrame.Name = Airflow:RandomString()
			LabelFrame.Parent = Section
			LabelFrame.AnchorPoint = Vector2.new(0, 0.5)
			LabelFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			LabelFrame.BackgroundTransparency = 1.000
			LabelFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			LabelFrame.BorderSizePixel = 0
			LabelFrame.Position = UDim2.new(0, 30, 0.5, 0)
			LabelFrame.Size = UDim2.new(1, -10, 0, config.Collapsible and 24 or 17)
			LabelFrame.ZIndex = 7
			LabelFrame.Font = Enum.Font.GothamMedium
			LabelFrame.Text = config.Name
			LabelFrame.TextColor3 = Color3.fromRGB(255, 255, 255)
			LabelFrame.TextSize = 13.000
			LabelFrame.TextWrapped = true
			LabelFrame.TextXAlignment = Enum.TextXAlignment.Left

			UIListLayout.Parent = Section
			UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.Padding = UDim.new(0, 5)

			__sniperHubConnect(Bindable.Event,function(value)
				if value then
					task.wait(0.1);

					Airflow:CreateAnimation(LabelFrame,1.2,nil,{
						TextTransparency = 0;
					})
				else
					Airflow:CreateAnimation(LabelFrame,0.5,nil,{
						TextTransparency = 1;
					})
				end
			end)

			__sniperHubConnect(UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'),function()
				Airflow:CreateAnimation(Section,0.4,Enum.EasingStyle.Quint,{
					Size = UDim2.new(1, 0, 0, (collapsed and 28 or UIListLayout.AbsoluteContentSize.Y + 4))
				});
			end);

			__sniperHubConnect(Section:GetPropertyChangedSignal("AbsoluteSize"),function()
				if not collapsed and Section.Size.Y.Offset >= UIListLayout.AbsoluteContentSize.Y then
					Section.ClipsDescendants = false;
				else
					Section.ClipsDescendants = true;
				end;
			end);


            if config.Collapsible then
                LabelFrame.AutoButtonColor=false
                local chevron=Instance.new("ImageLabel")
                chevron.BackgroundTransparency=1; chevron.Size=UDim2.fromOffset(14,14)
                chevron.Position=UDim2.new(0,2,.5,-7); chevron.Image=Airflow:GetIcon("chevron-down")
                chevron.Rotation=-90; chevron.ZIndex=8; chevron.Parent=LabelFrame
                LabelFrame.Text="     "..config.Name
                local icon=Instance.new("ImageLabel")
                icon.BackgroundTransparency=1; icon.Size=UDim2.fromOffset(16,16)
                icon.Position=UDim2.new(1,-22,.5,-8); icon.Image=Airflow:GetIcon(config.Icon or "folder")
                icon.ZIndex=8; icon.Parent=LabelFrame
                LabelFrame.TextXAlignment=Enum.TextXAlignment.Left
                __sniperHubConnect(LabelFrame.Activated,function()
                    collapsed=not collapsed
                    LabelFrame.Text="     "..config.Name
                    Airflow:CreateAnimation(chevron,.2,nil,{Rotation=collapsed and -90 or 0})
                    Section.ClipsDescendants=true
                    Airflow:CreateAnimation(Section,.25,Enum.EasingStyle.Quint,{
                        Size=UDim2.new(1,0,0,collapsed and 28 or UIListLayout.AbsoluteContentSize.Y+4)
                    })
                end)
            end
			local ID = "Section_"..config.Name.."_"..TabTable.Name.."_"..tostring(#Response.TabElements).."_"..tostring(ElementId);
			local SectionElements = Airflow:Elements(Section,Bindable,Response,ID);

			ElementId += 1;

			table.insert(TabTable.Sections,{
				Elements = SectionElements,
				ID = ID,
			})

			return SectionElements;
		end;

		function TabTable:GetSectionFromKey(idx)
			local codeX = string.split(idx,"_");
			local ID = codeX[#codeX];

			for i,v in next , TabTable.Sections do
				if v.ID == ID or tostring(v.ID) == tostring(ID) or v.ID == idx then
					return v.Elements;
				end;
			end;
		end;

		function TabTable:GetSectionFromId(idx)
			for i,v in next , TabTable.Sections do
				if v.ID == idx or tostring(v.ID) == tostring(idx) then
					return v.Elements;
				end;
			end;
		end;

		function TabTable:GetConfigs()
			local sections = {};

			for i,v in next , TabTable.Sections do
				sections[v.ID] = v.Elements:GetConfigs();
			end;

			return {
				Left = LeftElements:GetConfigs(),
				Right = RightElements:GetConfigs(),
				Sections = sections,
			};
		end;

		table.insert(Response.TabConfig,TabTable);

		return TabTable;
	end;

	local dragToggle = nil;
	local dragSpeed = 0.25;
	local dragStart = nil;
	local startPos = nil;

	local function updateInput(input)
		local delta = input.Position - dragStart;

		local position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y);

		Airflow:CreateAnimation(WindowFrame,dragSpeed,nil,{
			Position = position
		});
	end;

	__sniperHubConnect(Headers.InputBegan,function(input)
		if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then 
			dragToggle = true
			dragStart = input.Position
			startPos = WindowFrame.Position
			__sniperHubConnect(input.Changed,function()
				if input.UserInputState == Enum.UserInputState.End then
					dragToggle = false
				end
			end)
		end
	end)

	__sniperHubConnect(UserInputService.InputChanged,function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			if dragToggle then
				updateInput(input)
			end
		end
	end);

	__sniperHubConnect(UserInputService.InputBegan,function(input,IsType)
		if (input.KeyCode.Name == config.Keybind or input.KeyCode == config.Keybind) and not UserInputService:GetFocusedTextBox() then
			Response:SetVisible(not Response.Toggle);
		end;
	end);

	function Response:SetKeybind(new)
		config.Keybind = new;
	end;

	function Response:GetButton()
		local backpack = Instance.new("ImageButton")
		local UICorner = Instance.new("UICorner")
		local RowLabel = Instance.new("Frame")
		local UIListLayout = Instance.new("UIListLayout")
		local StyledTextLabel = Instance.new("TextLabel")
		local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
		local UIPadding = Instance.new("UIPadding")
		local IconHost = Instance.new("Frame")
		local IntegrationIconFrame = Instance.new("Frame")
		local UIListLayout_2 = Instance.new("UIListLayout")
		local IntegrationIcon = Instance.new("ImageLabel")
		local SelectedHighlighter = Instance.new("Frame")
		local corner = Instance.new("UICorner")
		local Highlighter = Instance.new("Frame")
		local corner_2 = Instance.new("UICorner")
		local _5 = Instance.new("Frame")

		backpack.Name = "airflow";
		backpack.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		backpack.BackgroundTransparency = 1.000
		backpack.BorderSizePixel = 0
		backpack.LayoutOrder = 9
		backpack.Size = UDim2.new(1, 0, 0, 56)
		backpack.AutoButtonColor = false

		UICorner.CornerRadius = UDim.new(0, 10)
		UICorner.Parent = backpack

		RowLabel.Name = "RowLabel"
		RowLabel.Parent = backpack
		RowLabel.BackgroundTransparency = 1.000
		RowLabel.BorderSizePixel = 0
		RowLabel.LayoutOrder = 9
		RowLabel.Size = UDim2.new(1, 0, 1, 0)

		UIListLayout.Parent = RowLabel
		UIListLayout.FillDirection = Enum.FillDirection.Horizontal
		UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		UIListLayout.Padding = UDim.new(0, 8)

		StyledTextLabel.Name = "StyledTextLabel"
		StyledTextLabel.Parent = RowLabel
		StyledTextLabel.BackgroundTransparency = 1.000
		StyledTextLabel.Size = UDim2.new(1, -52, 1, 0)
		StyledTextLabel.Font = Enum.Font.BuilderSansBold
		StyledTextLabel.Text = config.Name
		StyledTextLabel.TextColor3 = Color3.fromRGB(247, 247, 248)
		StyledTextLabel.TextScaled = true
		StyledTextLabel.TextSize = 20.000
		StyledTextLabel.TextWrapped = true
		StyledTextLabel.TextXAlignment = Enum.TextXAlignment.Left

		UITextSizeConstraint.Parent = StyledTextLabel
		UITextSizeConstraint.MaxTextSize = 20
		UITextSizeConstraint.MinTextSize = 15

		UIPadding.Parent = RowLabel
		UIPadding.PaddingLeft = UDim.new(0, 8)
		UIPadding.PaddingRight = UDim.new(0, 8)

		IconHost.Name = "IconHost"
		IconHost.Parent = RowLabel
		IconHost.BackgroundTransparency = 1.000
		IconHost.BorderSizePixel = 0
		IconHost.LayoutOrder = 9
		IconHost.Size = UDim2.new(0, 44, 0, 44)
		IconHost.ZIndex = 9

		IntegrationIconFrame.Name = "IntegrationIconFrame"
		IntegrationIconFrame.Parent = IconHost
		IntegrationIconFrame.BackgroundTransparency = 1.000
		IntegrationIconFrame.BorderSizePixel = 0
		IntegrationIconFrame.Size = UDim2.new(1, 0, 1, 0)

		UIListLayout_2.Parent = IntegrationIconFrame
		UIListLayout_2.FillDirection = Enum.FillDirection.Horizontal
		UIListLayout_2.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout_2.VerticalAlignment = Enum.VerticalAlignment.Center

		IntegrationIcon.Name = "IntegrationIcon"
		IntegrationIcon.Parent = IntegrationIconFrame
		IntegrationIcon.BackgroundTransparency = 1.000
		IntegrationIcon.Size = UDim2.new(0, 36, 0, 36)
		IntegrationIcon.Image = config.Logo
		IntegrationIcon.ImageColor3 = Color3.fromRGB(247, 247, 248)

		SelectedHighlighter.Name = "SelectedHighlighter"
		SelectedHighlighter.Parent = IconHost
		SelectedHighlighter.AnchorPoint = Vector2.new(0.5, 0.5)
		SelectedHighlighter.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		SelectedHighlighter.BackgroundTransparency = 0.850
		SelectedHighlighter.BorderSizePixel = 0
		SelectedHighlighter.Position = UDim2.new(0.5, 0, 0.5, 0)
		SelectedHighlighter.Size = UDim2.new(0, 36, 0, 36)
		SelectedHighlighter.Visible = false

		corner.CornerRadius = UDim.new(1, 0)
		corner.Name = "corner"
		corner.Parent = SelectedHighlighter

		Highlighter.Name = "Highlighter"
		Highlighter.Parent = IconHost
		Highlighter.AnchorPoint = Vector2.new(0.5, 0.5)
		Highlighter.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Highlighter.BackgroundTransparency = 0.850
		Highlighter.BorderSizePixel = 0
		Highlighter.Position = UDim2.new(0.5, 0, 0.5, 0)
		Highlighter.Size = UDim2.new(0, 36, 0, 36)
		Highlighter.Visible = false

		corner_2.CornerRadius = UDim.new(1, 0)
		corner_2.Name = "corner"
		corner_2.Parent = Highlighter

		_5.Name = "5"
		_5.Parent = IconHost
		_5.BackgroundTransparency = 1.000
		_5.Size = UDim2.new(1, 0, 1, 0)
		_5.ZIndex = 2

		__sniperHubConnect(backpack.MouseButton1Click,function()
			Response:SetVisible(not Response.Toggle)
		end);

		__sniperHubConnect(backpack.MouseEnter,function()
			Airflow:CreateAnimation(backpack,0.3,nil,{
				BackgroundColor3 = config.Hightlight,
				BackgroundTransparency = 0.85
			})
		end)

		__sniperHubConnect(backpack.MouseLeave,function()
			Airflow:CreateAnimation(backpack,0.3,nil,{
				BackgroundTransparency = 1
			})
		end)

		return backpack;
	end;

	local CreateResizable = function()
		Airflow:CreateAnimation(WindowFrame,0.5,nil,{
			AnchorPoint = Vector2.zero;
			Position = UDim2.new(0, (AirflowUI.AbsoluteSize.X / 2) - (WindowFrame.Size.X.Offset / 1.5), 0, (AirflowUI.AbsoluteSize.Y / 2) - (WindowFrame.Size.Y.Offset / 1.5))
		})

		local Resize = Instance.new("TextButton")
		local IsHold = false;

		Resize.Name = Airflow:RandomString();
		Resize.Parent = WindowFrame
		Resize.AnchorPoint = Vector2.new(0.5, 0.5)
		Resize.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Resize.BackgroundTransparency = 1.000
		Resize.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Resize.BorderSizePixel = 0
		Resize.Position = UDim2.new(1, 0, 1, 0)
		Resize.Rotation = 0.010
		Resize.Size = UDim2.new(0.075000003, 0, 0.075000003, 0)
		Resize.SizeConstraint = Enum.SizeConstraint.RelativeYY
		Resize.ZIndex = 100
		Resize.Font = Enum.Font.SourceSans
		Resize.Text = ""
		Resize.TextColor3 = Color3.fromRGB(0, 0, 0)
		Resize.TextSize = 14.000
		Resize.Active = true

		__sniperHubConnect(Resize.InputBegan,function(std)
			if std.UserInputType == Enum.UserInputType.MouseButton1 or std.UserInputType == Enum.UserInputType.Touch then
				IsHold = true
				if UserInputService.TouchEnabled then
					Resize.Size = UDim2.new(0.15, 85, 0.15, 85)
				end
			end
		end)

		__sniperHubConnect(Resize.InputEnded,function(std)
			if std.UserInputType == Enum.UserInputType.MouseButton1 or std.UserInputType == Enum.UserInputType.Touch then
				IsHold = false
				Resize.Size = UDim2.new(0.075, 0, 0.075, 0)
			end
		end)

		__sniperHubConnect(UserInputService.InputChanged,function(input)
			if IsHold and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and Response.Toggle then
				local pios = input.Position;

				local x = (pios.X - WindowFrame.AbsolutePosition.X) 

				local y = (pios.Y - WindowFrame.AbsolutePosition.Y) 

				if x < 483 then x = 483 end
				if y < 297 then y = 297 end

				local Offset = UDim2.new(0,x,0,y)
				local plus = UDim2.fromOffset(-(WindowFrame.AbsoluteSize.X - x) / 2, -(WindowFrame.AbsoluteSize.Y - y) / 2);

				TweenService:Create(WindowFrame , TweenInfo.new(0.05),{
					Size = Offset,
				}):Play();

				config.Scale = Offset;
			end;
		end);

		function Response:SetResizable(value)
			if value then
				Resize.Visible = true
			else
				Resize.Visible = false
			end;
		end;
	end;

	if config.Resizable then
		CreateResizable();

	else
		function Response:SetResizable(value)
			if value then
				config.Resizable = true;
				CreateResizable();
			end;
		end;
	end;

	if Airflow:IsMobile() then
		Airflow:Notify({
			Title = "Mobile",
			Content = "Open roblox options to open/close menu"
		});
	end;

	ToggleWindow(true);

	Response:Update();

	return Response;
end;

function Airflow:DrawList(config)
	config = config or {};
	config.Icon = config.Icon or "keyboard";
	config.Name = config.Name or "keybinds";

	local Response = {
		Toggle = true;
	};

	local AirflowUI = Instance.new("ScreenGui")
	local ListFrame = Instance.new("Frame")
	local UICorner = Instance.new("UICorner")
	local MainFrame = Instance.new("Frame")
	local LineV = Instance.new("Frame")
	local UIListLayout = Instance.new("UIListLayout")
	local UIStroke = Instance.new("UIStroke")
	local Headers = Instance.new("Frame")
	local UIListLayout_2 = Instance.new("UIListLayout")
	local Icon = Instance.new("ImageLabel")
	local UICorner_2 = Instance.new("UICorner")
	local WindowName = Instance.new("TextLabel")
	local static = Instance.new("ImageLabel")

	local ToggleFun = function(value)
		if value then
			Airflow:CreateAnimation(ListFrame,0.3,nil,{
				BackgroundTransparency = 0.600
			});

			Airflow:CreateAnimation(MainFrame,0.3,nil,{
				BackgroundTransparency = 0.3
			});

			Airflow:CreateAnimation(LineV,0.3,nil,{
				BackgroundTransparency = 0.500
			});

			Airflow:CreateAnimation(LineV,0.3,nil,{
				BackgroundTransparency = 0.500
			});

			Airflow:CreateAnimation(UIStroke,0.3,nil,{
				Transparency = 0.570
			});

			Airflow:CreateAnimation(Icon,0.3,nil,{
				ImageTransparency = 0
			});

			Airflow:CreateAnimation(WindowName,0.3,nil,{
				TextTransparency = 0.4
			});

			Airflow:CreateAnimation(static,0.3,nil,{
				ImageTransparency = 0.9
			});

			Airflow:CreateAnimation(ListFrame,0.3,nil,{
				Size = UDim2.new(0, 200, 0, UIListLayout.AbsoluteContentSize.Y + 40)
			});
		else
			Airflow:CreateAnimation(ListFrame,0.3,nil,{
				Size = UDim2.new(0, 200, 0, 0)
			});

			Airflow:CreateAnimation(ListFrame,0.3,nil,{
				BackgroundTransparency = 1
			});

			Airflow:CreateAnimation(MainFrame,0.3,nil,{
				BackgroundTransparency = 1
			});

			Airflow:CreateAnimation(LineV,0.3,nil,{
				BackgroundTransparency = 1
			});

			Airflow:CreateAnimation(LineV,0.3,nil,{
				BackgroundTransparency = 1
			});

			Airflow:CreateAnimation(UIStroke,0.3,nil,{
				Transparency = 1
			});

			Airflow:CreateAnimation(Icon,0.3,nil,{
				ImageTransparency = 1
			});

			Airflow:CreateAnimation(WindowName,0.3,nil,{
				TextTransparency = 1
			});

			Airflow:CreateAnimation(static,0.3,nil,{
				ImageTransparency = 1
			});
		end;
	end;

	AirflowUI.Name = Airflow:RandomString()
	AirflowUI.Parent = CoreGui
	AirflowUI.ResetOnSpawn = false
	AirflowUI.IgnoreGuiInset = true
	AirflowUI.ZIndexBehavior = Enum.ZIndexBehavior.Global;

	protect_gui(AirflowUI);
	Airflow:Blur(ListFrame);

	ListFrame.Active = true
	ListFrame.Name = Airflow:RandomString()
	ListFrame.Parent = AirflowUI
	ListFrame.BackgroundColor3 = Color3.fromRGB(166, 166, 166)
	ListFrame.BackgroundTransparency = 1
	ListFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ListFrame.BorderSizePixel = 0
	ListFrame.ClipsDescendants = true
	ListFrame.Position = UDim2.new(0, 100, 0, 100)
	ListFrame.Size = UDim2.new(0, 200, 0, 71)
	ListFrame.ZIndex = 120

	__sniperHubConnect(ListFrame:GetPropertyChangedSignal('Size'),function()
		if ListFrame.BackgroundTransparency >= 0.95 then
			AirflowUI.Enabled = false;
		else
			AirflowUI.Enabled = true;
		end;
	end)

	UICorner.CornerRadius = UDim.new(0, 2)
	UICorner.Parent = ListFrame

	MainFrame.Name = Airflow:RandomString()
	MainFrame.Parent = ListFrame
	MainFrame.AnchorPoint = Vector2.new(0, 1)
	MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
	MainFrame.BackgroundTransparency = 1
	MainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	MainFrame.BorderSizePixel = 0
	MainFrame.ClipsDescendants = true
	MainFrame.Position = UDim2.new(0, 0, 1, 0)
	MainFrame.Size = UDim2.new(1, 0, 1, -35)
	MainFrame.ZIndex = 123

	LineV.Name = Airflow:RandomString()
	LineV.Parent = MainFrame
	LineV.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
	LineV.BackgroundTransparency = 1
	LineV.BorderColor3 = Color3.fromRGB(0, 0, 0)
	LineV.BorderSizePixel = 0
	LineV.Size = UDim2.new(1, 0, 0, 1)
	LineV.ZIndex = 124

	UIListLayout.Parent = MainFrame
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 5)

	__sniperHubConnect(UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'),function()
		if Response.Toggle then
			Airflow:CreateAnimation(ListFrame,0.3,nil,{
				Size = UDim2.new(0, 200, 0, UIListLayout.AbsoluteContentSize.Y + 40)
			});
		end;
	end)

	UIStroke.Transparency = 1
	UIStroke.Color = Color3.fromRGB(125, 125, 125)
	UIStroke.Parent = ListFrame

	Headers.Name = Airflow:RandomString()
	Headers.Parent = ListFrame
	Headers.AnchorPoint = Vector2.new(0.5, 0)
	Headers.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Headers.BackgroundTransparency = 1.000
	Headers.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Headers.BorderSizePixel = 0
	Headers.Position = UDim2.new(0.5, 0, 0, 5)
	Headers.Size = UDim2.new(1, -15, 0, 25)
	Headers.ZIndex = 120

	UIListLayout_2.Parent = Headers
	UIListLayout_2.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout_2.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout_2.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout_2.Padding = UDim.new(0, 5)

	Icon.Name = Airflow:RandomString()
	Icon.Parent = Headers
	Icon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Icon.BackgroundTransparency = 1.000
	Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Icon.BorderSizePixel = 0
	Icon.Size = UDim2.new(0, 20, 0, 20)
	Icon.ZIndex = 122
	Icon.Image = Airflow:GetIcon(config.Icon);
	Icon.ImageTransparency = 1

	UICorner_2.CornerRadius = UDim.new(1, 0)
	UICorner_2.Parent = Icon

	WindowName.Name = Airflow:RandomString()
	WindowName.Parent = Headers
	WindowName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	WindowName.BackgroundTransparency = 1.000
	WindowName.BorderColor3 = Color3.fromRGB(0, 0, 0)
	WindowName.BorderSizePixel = 0
	WindowName.Size = UDim2.new(0, 60, 0, 20)
	WindowName.ZIndex = 122
	WindowName.Font = Enum.Font.GothamMedium
	WindowName.Text = config.Name
	WindowName.TextColor3 = Color3.fromRGB(255, 255, 255)
	WindowName.TextSize = 15.000
	WindowName.TextTransparency = 1

	static.Name = Airflow:RandomString()
	static.Parent = ListFrame
	static.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	static.BackgroundTransparency = 1.000
	static.BorderColor3 = Color3.fromRGB(0, 0, 0)
	static.BorderSizePixel = 0
	static.Size = UDim2.new(1, 0, 1, 0)
	static.ZIndex = 120
	static.Image = "rbxassetid://9579075682"
	static.ImageTransparency = 0.9
	static.ScaleType = Enum.ScaleType.Crop
	static.ImageTransparency = 1

	function Response:AddFrame(config) : KeyValue
		config = config or {};
		config.Key = config.Key or "key";
		config.Value = config.Value or "Value";

		local Frame = Instance.new("Frame")
		local name = Instance.new("TextLabel")
		local value = Instance.new("TextLabel")

		Frame.Parent = MainFrame
		Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame.BackgroundTransparency = 1.000
		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BorderSizePixel = 0
		Frame.Size = UDim2.new(1, 0, 0, 25)
		Frame.ZIndex = 124

		name.Name = Airflow:RandomString()
		name.Parent = Frame
		name.AnchorPoint = Vector2.new(0, 0.5)
		name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		name.BackgroundTransparency = 1.000
		name.BorderColor3 = Color3.fromRGB(0, 0, 0)
		name.BorderSizePixel = 0
		name.Position = UDim2.new(0, 10, 0.5, 0)
		name.Size = UDim2.new(1, 0, 1, 0)
		name.ZIndex = 125
		name.Font = Enum.Font.GothamMedium
		name.Text = config.Key
		name.TextColor3 = Color3.fromRGB(255, 255, 255)
		name.TextSize = 14.000
		name.TextXAlignment = Enum.TextXAlignment.Left

		value.Name = Airflow:RandomString()
		value.Parent = Frame
		value.AnchorPoint = Vector2.new(1, 0.5)
		value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		value.BackgroundTransparency = 1.000
		value.BorderColor3 = Color3.fromRGB(0, 0, 0)
		value.BorderSizePixel = 0
		value.Position = UDim2.new(1, -10, 0.5, 0)
		value.Size = UDim2.new(1, 0, 1, 0)
		value.ZIndex = 125
		value.Font = Enum.Font.GothamMedium
		value.Text = config.Value
		value.TextColor3 = Color3.fromRGB(255, 255, 255)
		value.TextSize = 13.000
		value.TextTransparency = 0.500
		value.TextXAlignment = Enum.TextXAlignment.Right

		return {
			SetKey = function(self , KEY)
				config.Key = KEY;
				name.Text = config.Key
			end,

			SetValue = function(self , VALUE)
				config.Value = VALUE;
				value.Text = config.Value
			end,

			Visible = function(self , VALUE)
				Frame.Visible = VALUE;
			end,
		}
	end;

	ToggleFun(true);

	function Response:Visible(value)
		if value then
			Response.Toggle = true
			ToggleFun(true);
		else
			Response.Toggle = false
			ToggleFun(false);
		end;
	end;

	local dragToggle = nil;
	local dragSpeed = 0.25;
	local dragStart = nil;
	local startPos = nil;

	local function updateInput(input)
		local delta = input.Position - dragStart
		local position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y);

		Airflow:CreateAnimation(ListFrame,dragSpeed,nil,{
			Position = position
		});
	end;

	__sniperHubConnect(ListFrame.InputBegan,function(input)
		if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then 
			dragToggle = true
			dragStart = input.Position
			startPos = ListFrame.Position
			__sniperHubConnect(input.Changed,function()
				if input.UserInputState == Enum.UserInputState.End then
					dragToggle = false
				end
			end)
		end
	end)

	__sniperHubConnect(UserInputService.InputChanged,function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			if dragToggle then
				updateInput(input)
			end
		end
	end);

	return Response;
end;

do
	local Notifier = Instance.new("Frame")
	local UIListLayout = Instance.new("UIListLayout")

	Notifier.Name = Airflow:RandomString()
	Notifier.Parent = Airflow.ScreenGui
	Notifier.AnchorPoint = Vector2.new(1, 0)
	Notifier.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Notifier.BackgroundTransparency = 1.000
	Notifier.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Notifier.BorderSizePixel = 0
	Notifier.Position = UDim2.new(1, -5, 0, 5)
	Notifier.Size = UDim2.new(0, 150, 0, 10)

	UIListLayout.Parent = Notifier
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 0)

	function Airflow:Notify(config)
		config = config or {};
		config.Title = config.Title or "Notification";
		config.Content = config.Content or "";
		config.Duration = config.Duration or 5;

		local Frame = Instance.new("Frame")
		local MainFrame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local static = Instance.new("ImageLabel")
		local Title = Instance.new("TextLabel")
		local Content = Instance.new("TextLabel")

		Frame.Parent = Notifier
		Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Frame.BackgroundTransparency = 1.000
		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BorderSizePixel = 0
		Frame.Size = UDim2.new(0, 200, 0, 40)

		MainFrame.Name = Airflow:RandomString()
		MainFrame.Parent = Frame
		MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
		MainFrame.BackgroundTransparency = 0.200
		MainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MainFrame.BorderSizePixel = 0
		MainFrame.Size = UDim2.new(0, 200, 0, 40)
		MainFrame.ZIndex = 121
		MainFrame.Position = UDim2.fromScale(1,0)

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = MainFrame

		UIStroke.Transparency = 0.570
		UIStroke.Color = Color3.fromRGB(66, 66, 66)
		UIStroke.Parent = MainFrame

		static.Name = Airflow:RandomString()
		static.Parent = MainFrame
		static.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		static.BackgroundTransparency = 1.000
		static.BorderColor3 = Color3.fromRGB(0, 0, 0)
		static.BorderSizePixel = 0
		static.Size = UDim2.new(1, 0, 1, 0)
		static.ZIndex = 120
		static.Image = "rbxassetid://9579075682"
		static.ImageTransparency = 0.900
		static.ScaleType = Enum.ScaleType.Crop

		Title.Name = Airflow:RandomString()
		Title.Parent = MainFrame
		Title.AnchorPoint = Vector2.new(0.5, 0)
		Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Title.BackgroundTransparency = 1.000
		Title.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Title.BorderSizePixel = 0
		Title.Position = UDim2.new(0.5, 0, 0, 5)
		Title.Size = UDim2.new(1, -10, 0, 15)
		Title.ZIndex = 123
		Title.Font = Enum.Font.GothamMedium
		Title.Text = config.Title
		Title.TextColor3 = Color3.fromRGB(255, 255, 255)
		Title.TextSize = 14.000
		Title.TextXAlignment = Enum.TextXAlignment.Left
		Title.TextTransparency = 1;

		task.delay(0.275,Airflow.CreateAnimation,Airflow,Title,0.4,nil,{
			TextTransparency = 0
		})

		Content.Name = Airflow:RandomString()
		Content.Parent = MainFrame
		Content.AnchorPoint = Vector2.new(0.5, 0)
		Content.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Content.BackgroundTransparency = 1.000
		Content.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Content.BorderSizePixel = 0
		Content.Position = UDim2.new(0.5, 0, 0, 20)
		Content.Size = UDim2.new(1, -10, 1, -20)
		Content.ZIndex = 123
		Content.Font = Enum.Font.GothamMedium
		Content.Text = config.Content
		Content.TextColor3 = Color3.fromRGB(255, 255, 255)
		Content.TextSize = 12.000
		Content.TextTransparency = 1
		Content.TextXAlignment = Enum.TextXAlignment.Left
		Content.TextYAlignment = Enum.TextYAlignment.Top
		task.delay(0.325,Airflow.CreateAnimation,Airflow,Content,0.5,nil,{
			TextTransparency = 0.3
		})

		local UpdateScale = function()
			local TitleScale = TextService:GetTextSize(Title.Text,Title.TextSize,Title.Font,Vector2.new(math.huge,math.huge));

			if not Content.Text:byte() then

				Airflow:CreateAnimation(Frame,0.2,nil,{
					Size = UDim2.fromOffset(TitleScale.X + 5 , 45);
				});

				Airflow:CreateAnimation(MainFrame,0.2,nil,{
					Size = UDim2.fromOffset(TitleScale.X + 5 , 40);
				});
			else
				local ContentScale = TextService:GetTextSize(Content.Text,Content.TextSize,Content.Font,Vector2.new(math.huge,math.huge));

				local Long = ((ContentScale.X > TitleScale.X) and ContentScale.X) or TitleScale.X;

				Airflow:CreateAnimation(Frame,0.2,nil,{
					Size = UDim2.fromOffset(Long + 10 , ContentScale.Y + 30);
				});

				Airflow:CreateAnimation(MainFrame,0.2,nil,{
					Size = UDim2.fromOffset(Long + 10 , ContentScale.Y + 25);
				});
			end;
		end;

		UpdateScale();

		Airflow:CreateAnimation(MainFrame,0.4,nil,{
			Position = UDim2.fromScale(0,0)
		})

		if typeof(config.Duration) == 'boolean' then
			return {
				Close = function()
					Airflow:CreateAnimation(MainFrame,0.4,nil,{
						Position = UDim2.new(1.5,100,0,0)
					}).Completed:Connect(function()
						Airflow:CreateAnimation(Frame,0.4,nil,{
							Size = UDim2.fromScale(0,0)
						}).Completed:Connect(function()
							Frame:Destroy()
						end)
					end)
				end,
				SetText = function(self , i)
					Title.Text = i;
					UpdateScale();
				end,
				SetContent = function(self , i)
					Content.Text = i;
					UpdateScale();
				end,
			}
		else
			task.delay(config.Duration,function()
				Airflow:CreateAnimation(MainFrame,0.4,nil,{
					Position = UDim2.new(1.5,100,0,0)
				}).Completed:Connect(function()
					Airflow:CreateAnimation(Frame,0.4,nil,{
						Size = UDim2.fromScale(0,0)
					}).Completed:Connect(function()
						Frame:Destroy()
					end)
				end)
			end)
		end;
	end;
end;


return Airflow;

end)()

-- crackhub visuals. Airflow UI by 4lpaca (MIT) is embedded above.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local settings = {
    enabled = false, boxes = true, names = true, avatars = false,
    arrows = false, distance = true, skeleton = false, glow = false,
    materials = false, healthBar = true, healthText = true, npcs = false, teamCheck = true, maxDistance = 3000,
}
local neutral = Color3.fromRGB(235, 240, 255)
local records, connections = {}, {}
local destroyed = false
local gui = Instance.new("ScreenGui")
gui.Name = "crackhub_visuals"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 10000
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() gui.ScreenInsets=Enum.ScreenInsets.None end)
local parented=false
if type(gethui)=="function" then
    local ok,parent=pcall(gethui)
    if ok and typeof(parent)=="Instance" then
        parented=pcall(function() gui.Parent=parent end)
    end
end
if not parented then
    parented=pcall(function() gui.Parent=game:GetService("CoreGui") end)
end
if not parented then gui.Parent=LocalPlayer:WaitForChild("PlayerGui") end
local protect=protect_gui or protectgui or (syn and syn.protect_gui)
if type(protect)=="function" then pcall(protect,gui) end
local materialFolder = Instance.new("Folder")
materialFolder.Name = "crackhub_materials"
materialFolder.Parent = Workspace

local function connect(signal, callback)
    local connection = signal:Connect(callback)
    table.insert(connections, connection)
    return connection
end

-- Covers the PlayerGui fallback on executors without protected GUI parenting.
connect(gui:GetPropertyChangedSignal("Enabled"),function()
    if not destroyed and not gui.Enabled then gui.Enabled=true end
end)

local function make(className, properties, parent)
    local object = Instance.new(className)
    for key, value in pairs(properties) do object[key] = value end
    object.Parent = parent
    return object
end

local function label(parent)
    return make("TextLabel", {
        BackgroundTransparency = 1, BorderSizePixel = 0, Text = "",
        TextColor3 = neutral, TextStrokeColor3 = Color3.new(), TextStrokeTransparency = 0.2,
        TextSize = 13, Font = Enum.Font.Code, Size = UDim2.fromOffset(220, 18),
        AnchorPoint = Vector2.new(0.5, 0), ZIndex = 4, Visible = false,
    }, parent)
end

local function line(parent)
    return make("Frame", {BackgroundColor3 = neutral, BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5), ZIndex = 3, Visible = false}, parent)
end

local function setLine(object, a, b, color)
    local delta = b - a
    object.Position = UDim2.fromOffset((a.X+b.X)/2, (a.Y+b.Y)/2)
    object.Size = UDim2.fromOffset(delta.Magnitude, 1)
    object.Rotation = math.deg(math.atan2(delta.Y, delta.X))
    object.BackgroundColor3 = color
    object.Visible = true
end

local entities={}
function entities.isPlayer(player) return player:IsA("Player") end
function entities.character(player)
 local character=player.Character
 if character and character.Parent then return character end
 local fallback=Workspace:FindFirstChild(player.Name)
 if fallback and fallback:IsA("Model") then return fallback end
 return nil
end
function entities.root(character) return character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso") or character.PrimaryPart) end
function entities.health(character)
 local h=character and character:FindFirstChildOfClass("Humanoid")
 if h then return h.Health,h.MaxHealth,h end
 return nil
end
function entities.friendly(player)
 return player~=LocalPlayer and not LocalPlayer.Neutral and not player.Neutral and LocalPlayer.Team~=nil and player.Team==LocalPlayer.Team
end
local function clearMaterials(record)
    for _, part in pairs(record.materials) do part:Destroy() end
    table.clear(record.materials)
end

local function hide(record)
    for _, object in ipairs(record.widgets) do object.Visible = false end
    record.highlight.Enabled = false
    if next(record.materials) then clearMaterials(record) end
end

local function addPlayer(player)
    if player == LocalPlayer or records[player] then return end
    local holder = make("Frame", {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}, gui)
    local record = {holder = holder, materials = {}, widgets = {}}
    local function widget(object)
        table.insert(record.widgets, object)
        return object
    end
    record.box = widget(make("Frame", {BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false}, holder))
    record.stroke = make("UIStroke", {Thickness = 1, Color = neutral}, record.box)
    record.name = widget(label(holder))
    record.distance = widget(label(holder))
    record.hpText = widget(label(holder))
    record.hpBack = widget(make("Frame", {BorderSizePixel = 0, BackgroundColor3 = Color3.fromRGB(15,15,18), Visible = false}, holder))
    record.hpFill = make("Frame", {BorderSizePixel = 0, BackgroundColor3 = Color3.fromRGB(80,235,115)}, record.hpBack)
    record.avatar = widget(make("ImageLabel", {BackgroundTransparency = 1, Size = UDim2.fromOffset(28,28),
        AnchorPoint = Vector2.new(0.5,1), Visible = false}, holder))
    record.arrow = widget(label(holder))
    record.arrow.Text = "▲"
    record.arrow.TextSize = 26
    record.arrow.Size = UDim2.fromOffset(32,32)
    record.arrow.AnchorPoint = Vector2.new(0.5,0.5)
    record.skeleton = {}
    for i=1, 14 do record.skeleton[i] = widget(line(holder)) end
    record.highlight = make("Highlight", {Name = "crackhub_glow", Enabled = false,
        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, FillTransparency = 0.6,
        OutlineTransparency = 0}, holder)
    records[player] = record
    if entities.isPlayer(player) then task.spawn(function()
        local ok, image = pcall(function()
            return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
        end)
        if ok and records[player] == record and not destroyed then record.avatar.Image = image end
    end) end
end

local function removePlayer(player)
    local record = records[player]
    if not record then return end
    clearMaterials(record)
    record.holder:Destroy()
    records[player] = nil
end

local r15 = {
    {"Head","UpperTorso"}, {"UpperTorso","LowerTorso"},
    {"UpperTorso","LeftUpperArm"}, {"LeftUpperArm","LeftLowerArm"}, {"LeftLowerArm","LeftHand"},
    {"UpperTorso","RightUpperArm"}, {"RightUpperArm","RightLowerArm"}, {"RightLowerArm","RightHand"},
    {"LowerTorso","LeftUpperLeg"}, {"LeftUpperLeg","LeftLowerLeg"}, {"LeftLowerLeg","LeftFoot"},
    {"LowerTorso","RightUpperLeg"}, {"RightUpperLeg","RightLowerLeg"}, {"RightLowerLeg","RightFoot"},
}
local r6 = {{"Head","Torso"}, {"Torso","Left Arm"}, {"Torso","Right Arm"}, {"Torso","Left Leg"}, {"Torso","Right Leg"}}

local function screen(camera, position)
    local point, onScreen = camera:WorldToViewportPoint(position)
    return Vector2.new(point.X, point.Y), onScreen and point.Z > 0
end

local function updateMaterials(record, character, color)
    if not settings.materials then
        if next(record.materials) then clearMaterials(record) end
        return
    end
    for source, part in pairs(record.materials) do
        if not source:IsDescendantOf(character) then part:Destroy(); record.materials[source] = nil end
    end
    for _, source in ipairs(character:GetChildren()) do
        if source:IsA("BasePart") and source.Name ~= "HumanoidRootPart" then
            local part = record.materials[source]
            if not part then
                -- Plain visual parts avoid cloning scripts, tools or the live character.
                part = make("Part", {Name = "crackhub_material", Anchored = true,
                    CanCollide = false, CanTouch = false, CanQuery = false, CastShadow = false,
                    Material = Enum.Material.ForceField, Transparency = 0.35}, materialFolder)
                record.materials[source] = part
            end
            part.Size = source.Size + Vector3.new(0.025,0.025,0.025)
            part.CFrame = source.CFrame
            if part.Color~=color then part.Color = color end
        end
    end
end

local function updatePlayer(player, record, camera)
    -- Hide 2D elements first so toggles and off-screen transitions cannot leave stale labels.
    for _, object in ipairs(record.widgets) do object.Visible = false end
    local character = entities.character(player)
    local hp,maxHp,humanoid = entities.health(character)
    local root = entities.root(character)
    if not settings.enabled or not character or not root or not hp or hp<=0
        or (not entities.isPlayer(player) and not settings.npcs)
        or (settings.teamCheck==true and entities.friendly(player)) then hide(record); return end
    if record.character ~= character then
        clearMaterials(record)
        record.character = character
    end
    local localRoot=entities.root(LocalPlayer.Character)
    local origin=localRoot and localRoot.Position or camera.CFrame.Position
    if (root.Position-origin).Magnitude>settings.maxDistance then hide(record); return end
    local color = neutral
    record.highlight.Adornee = character
    record.highlight.FillColor = color
    record.highlight.OutlineColor = color
    record.highlight.Enabled = settings.glow
    updateMaterials(record, character, color)

    local center, visible = screen(camera, root.Position)
    local viewport = camera.ViewportSize
    if not visible then
        if settings.arrows then
            local relative = camera.CFrame:PointToObjectSpace(root.Position)
            local direction = Vector2.new(relative.X, -relative.Y)
            if relative.Z >= 0 then direction = Vector2.new(-direction.X, direction.Y) end
            if direction.Magnitude < 0.01 then direction = Vector2.new(0,-1) end
            direction = direction.Unit
            local half = viewport / 2
            local limitX, limitY = math.max(half.X-36,1), math.max(half.Y-36,1)
            local radius = math.min(limitX/math.max(math.abs(direction.X),0.001), limitY/math.max(math.abs(direction.Y),0.001))
            local position = half + direction * radius
            record.arrow.Position = UDim2.fromOffset(position.X,position.Y)
            record.arrow.Rotation = math.deg(math.atan2(direction.Y,direction.X)) + 90
            record.arrow.TextColor3 = color
            record.arrow.Visible = true
        end
        return
    end

    local height = math.max(5, (humanoid and humanoid.HipHeight or 2) + root.Size.Y + 2)
    local top = camera:WorldToViewportPoint(root.Position + camera.CFrame.UpVector*height/2)
    local bottom = camera:WorldToViewportPoint(root.Position - camera.CFrame.UpVector*height/2)
    if top.Z <= 0 or bottom.Z <= 0 then return end
    local h = math.abs(bottom.Y-top.Y)
    if h < 3 then return end
    local w = h * 0.56
    local x,y = center.X-w/2, center.Y-h/2
    if settings.boxes then
        record.box.Position = UDim2.fromOffset(x,y)
        record.box.Size = UDim2.fromOffset(w,h)
        record.stroke.Color = color
        record.box.Visible = true
    end
    if settings.names then
        if entities.isPlayer(player) then
            record.name.Text = player.DisplayName == player.Name and player.Name or player.DisplayName .. " (@" .. player.Name .. ")"
        else record.name.Text = tostring(player:GetAttribute("DisplayName") or player.Name) .. " [NPC]" end
        record.name.Position = UDim2.fromOffset(center.X,y-20)
        record.name.TextColor3 = color
        record.name.Visible = true
    end
    if settings.avatars and entities.isPlayer(player) then
        record.avatar.Position = UDim2.fromOffset(center.X,y-(settings.names and 21 or 2))
        record.avatar.Visible = true
    end
    if settings.distance then
        local localRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local origin = localRoot and localRoot.Position or camera.CFrame.Position
        record.distance.Text = string.format("%d studs", math.floor((origin-root.Position).Magnitude+0.5))
        record.distance.Position = UDim2.fromOffset(center.X,y+h+3)
        record.distance.Visible = true
    end
    local health = math.max(hp,0)
    local fraction = math.clamp(health/math.max(maxHp,1),0,1)
    local hpColor = Color3.fromRGB(255,75,75):Lerp(Color3.fromRGB(70,240,100),fraction)
    if settings.healthBar then
        record.hpBack.Position = UDim2.fromOffset(x-7,y-1)
        record.hpBack.Size = UDim2.fromOffset(4,h+2)
        record.hpBack.Visible = true
        record.hpFill.Position = UDim2.new(0,1,1-fraction,0)
        record.hpFill.Size = UDim2.new(1,-2,fraction,0)
        record.hpFill.BackgroundColor3 = hpColor
    end
    if settings.healthText then
        record.hpText.Text = string.format("%d HP",math.ceil(health))
        record.hpText.Position = UDim2.fromOffset(x-36,y+h*(1-fraction)-8)
        record.hpText.TextColor3 = hpColor
        record.hpText.Visible = true
    end
    if settings.skeleton and humanoid then
        local pairsList = humanoid.RigType == Enum.HumanoidRigType.R15 and r15 or r6
        for i, names in ipairs(pairsList) do
            local first,second = character:FindFirstChild(names[1]),character:FindFirstChild(names[2])
            if first and second and first:IsA("BasePart") and second:IsA("BasePart") then
                local a, av = screen(camera,first.Position)
                local b, bv = screen(camera,second.Position)
                if av and bv then setLine(record.skeleton[i],a,b,color) end
            end
        end
    end
end


-- Metadata-only weapon report: no hooks, decompilation, require or remote calls.
local function startAimScan()
 local rows={"CRACKHUB WEAPON METADATA v3","PlaceId = "..game.PlaceId,"GameId = "..game.GameId,"Gravity = "..Workspace.Gravity}
 local maximum=400
 local entries=0
 local seen={}
 local function add(value) if #rows<2200 then rows[#rows+1]=tostring(value) end end
 local function entry(object)
  if seen[object] or entries>=maximum then return end
  seen[object]=true; entries=entries+1
  local ok,path=pcall(function() return object:GetFullName() end)
  add((ok and path or object.Name).." ["..object.ClassName.."]")
  local good,attrs=pcall(function() return object:GetAttributes() end)
  if good then
   local count=0
   for key,value in pairs(attrs) do count=count+1; if count>25 then break end; add("  "..key.." = "..tostring(value):sub(1,180)) end
  end
  if object:IsA("ValueBase") then pcall(function() add("  Value = "..tostring(object.Value)) end) end
 end
 local function relevant(name)
  name=string.lower(name)
  for _,word in ipairs({"weapon","sniper","awp","shoot","bullet","raycast","firearm","gun","projectile"}) do
   if name:find(word,1,true) then return true end
  end
  return false
 end
 entry(LocalPlayer)
 local character=LocalPlayer.Character
 if character then
  entry(character)
  for _,tool in ipairs(character:GetChildren()) do
   if tool:IsA("Tool") then
    entry(tool)
    for _,object in ipairs(tool:GetDescendants()) do entry(object) end
   end
  end
 end
 local queue={}; local head=1
 for _,root in pairs({game:GetService("ReplicatedStorage"),LocalPlayer:FindFirstChild("PlayerScripts"),LocalPlayer:FindFirstChildOfClass("Backpack")}) do
  if root then queue[#queue+1]={object=root,depth=0} end
 end
 local visited=0
 while head<=#queue and visited<4000 and entries<maximum and not destroyed do
  local item=queue[head]; queue[head]=false; head=head+1; visited=visited+1
  local object=item.object
  if relevant(object.Name) or object:IsA("Tool") then entry(object) end
  if item.depth<9 then
   local ok,children=pcall(function() return object:GetChildren() end)
   if ok then for _,child in ipairs(children) do if #queue<8000 then queue[#queue+1]={object=child,depth=item.depth+1} end end end
  end
  if visited%100==0 then task.wait() end
 end
 add("Visited="..visited.."; entries="..entries)
 add("Metadata only. No outgoing observation, function hooks or source extraction.")
 local report=table.concat(rows,"\n")
 env.__sniperAimReport={placeId=game.PlaceId,text=report}
 if type(writefile)=="function" then pcall(writefile,"SniperWeaponReport_"..game.PlaceId..".txt",report) end
end

local window=nil
local Input=game:GetService("UserInputService")
local sniperAim=(function()
 local cfg={enabled=false,teamCheck=true,visible=true,radius=180,distance=2000,part="Head",showCircle=true}
 local gc=getgc or env.getgc
 local hook=hookfunction or env.hookfunction
 local getEnv=getfenv or env.getfenv
 local inspect=debug and debug.info
 local installed={}
 local tool,client=nil,nil
 local nextScan=0
 local closed=false
 local status="Disabled"
 local statusLabel=nil
 local circle=make("Frame",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Visible=false,ZIndex=15},gui)
 make("UICorner",{CornerRadius=UDim.new(1,0)},circle)
 make("UIStroke",{Thickness=1,Color=Color3.fromRGB(130,200,255)},circle)
 local params=RaycastParams.new(); params.FilterType=Enum.RaycastFilterType.Exclude
 local function validTarget(player)
  local character=player.Character
  local humanoid=character and character:FindFirstChildOfClass("Humanoid")
  local part=character and character:FindFirstChild(cfg.part)
  return player~=LocalPlayer and (not cfg.teamCheck or not entities.friendly(player))
   and humanoid and humanoid.Health>0 and part and part:IsA("BasePart") and not character:FindFirstChildOfClass("ForceField") and part
 end
 local function selectTarget(origin)
  local camera=Workspace.CurrentCamera
  if not camera then return nil end
  params.FilterDescendantsInstances={LocalPlayer.Character,camera,materialFolder}
  local center=camera.ViewportSize/2
  local best,score=nil,cfg.radius
  for _,player in ipairs(Players:GetPlayers()) do
   local part=validTarget(player)
   if part and (part.Position-origin).Magnitude<=cfg.distance then
    local projected,visible=camera:WorldToViewportPoint(part.Position)
    if visible and projected.Z>0 then
     local distance=(Vector2.new(projected.X,projected.Y)-center).Magnitude
     if distance<score then
      local hit=cfg.visible and Workspace:Raycast(origin,part.Position-origin,params) or nil
      if not hit or hit.Instance:IsDescendantOf(part.Parent) then best=part; score=distance end
     end
    end
   end
  end
  return best
 end
 local function install(now)
  if not cfg.enabled or not client or installed[client] or now<nextScan then return end
  nextScan=now+4
  if type(gc)~="function" or type(hook)~="function" or type(getEnv)~="function" or type(inspect)~="function" then
   status="Unsupported: needs getgc, hookfunction, getfenv and debug.info"; return
  end
  local ok,functions=pcall(gc,false)
  if not ok or type(functions)~="table" then status="Weapon function scan unavailable"; return end
  local found=nil
  for _,fn in ipairs(functions) do
   if type(fn)=="function" then
    local good,name=pcall(inspect,fn,"n")
    if good and name=="performShot" then
     local envOk,context=pcall(getEnv,fn)
     if envOk and type(context)=="table" and rawget(context,"script")==client then
      if found then status="Ambiguous weapon function; no hook installed"; return end
      found=fn
     end
    end
   end
  end
  if not found then status="performShot not exposed by executor"; return end
  local boundClient=client
  local original=nil
  local wrapper=function(origin,direction,...)
   if not closed and cfg.enabled and client==boundClient and tool and tool.Parent==LocalPlayer.Character
      and not window.Toggle and not Input:GetFocusedTextBox() and not game:GetService("GuiService").MenuIsOpen
      and typeof(origin)=="Vector3" and typeof(direction)=="Vector3" then
    local ok,part=pcall(selectTarget,origin)
    if ok and part then
     local delta=part.Position-origin
     if delta.Magnitude>.001 then direction=delta.Unit end
    end
   end
   return original(origin,direction,...)
  end
  local success,value=pcall(hook,found,wrapper)
  if success and type(value)=="function" then
   original=value; installed[boundClient]={fn=found,original=value}; status="Adapter installed; server hit acceptance unverified"
  else status="Function hook failed: "..tostring(value) end
 end
 local function step(now,camera)
  local character=LocalPlayer.Character
  local equipped=character and character:FindFirstChildOfClass("Tool")
  if equipped and equipped:GetAttribute("BaseId")~="SNIPER" and not equipped.Name:upper():find("SNIPER",1,true) then equipped=nil end
  local scriptObject=equipped and equipped:FindFirstChild("Client")
  if scriptObject~=client then tool=equipped; client=scriptObject; nextScan=0 end
  if not cfg.enabled then status="Disabled"
  elseif not client then status="Equip a sniper"
  elseif installed[client] then status="Adapter installed; server hit acceptance unverified"
  else install(now) end
  circle.Visible=cfg.enabled and cfg.showCircle and not window.Toggle
  circle.Position=UDim2.fromOffset(camera.ViewportSize.X/2,camera.ViewportSize.Y/2)
  circle.Size=UDim2.fromOffset(cfg.radius*2,cfg.radius*2)
  if statusLabel then statusLabel:Edit(status) end
 end
 local function controls(tab)
  local s=tab:AddSection({Name="Silent aim",Icon="crosshair",Position="left",Collapsible=true})
  s:AddToggle({Name="Enable silent aim",Default=false,Callback=function(value) cfg.enabled=value; nextScan=0 end})
  s:AddToggle({Name="Team check",Default=true,Callback=function(value) cfg.teamCheck=value end})
  s:AddToggle({Name="Visible targets only",Default=true,Callback=function(value) cfg.visible=value end})
  s:AddToggle({Name="Show FOV circle",Default=true,Callback=function(value) cfg.showCircle=value end})
  s:AddSlider({Name="FOV radius (pixels)",Min=30,Max=450,Default=180,Round=0,Callback=function(value) cfg.radius=value end})
  s:AddSlider({Name="Maximum shot distance",Min=100,Max=2000,Default=2000,Round=0,Callback=function(value) cfg.distance=value end})
  s:AddDropdown({Name="Target part",Values={"Head","UpperTorso","HumanoidRootPart"},Default="Head",Callback=function(value) cfg.part=value end})
  statusLabel=s:AddLabel(status)
  s:AddLabel("Scoped and unscoped use the same weapon adapter")
  s:AddLabel("Close the menu with RightShift before firing")
 end
 return {step=step,controls=controls,clear=function()
  closed=true; cfg.enabled=false; circle:Destroy()
  -- Installed wrappers become inert and forward the original shot unchanged.
  -- Avoid restoring over another script's later hook.
 end}
end)()

local function cleanup()
 if destroyed then return end
 destroyed=true
 sniperAim.clear()
 for _,connection in ipairs(connections) do connection:Disconnect() end
 for player in pairs(records) do removePlayer(player) end
 gui:Destroy(); materialFolder:Destroy()
 for _,connection in ipairs(airflowConnections) do connection:Disconnect() end
 for _,surface in ipairs(airflowWindows) do surface:Destroy() end
 if Airflow.ScreenGui then Airflow.ScreenGui:Destroy() end
 if env.__sniperHub==cleanup then env.__sniperHub=nil end
end
env.__sniperHub=cleanup
local ok,problem=xpcall(function()
 window=Airflow:Init({Name="CrackHub",Version="Sniper 5.0",Keybind="RightShift",UnlockMouse=true})
 local group=window:DrawTab({Name="Visuals",Icon="palette",IsGroup=true})
 local tab=window:DrawTab({Name="ESP",Icon="eye",ParentGroup=group,Order=0})
 local main=tab:AddSection({Name="Players",Icon="users",Position="left",Collapsible=true})
 local effects=tab:AddSection({Name="Effects",Icon="wand-2",Position="right",Collapsible=true})
 local function toggle(section,name,key)
  section:AddToggle({Name=name,Default=settings[key],Callback=function(value)
   settings[key]=value==true
   if key=="teamCheck" then
    for _,player in ipairs(Players:GetPlayers()) do addPlayer(player) end
   end
   if not value then for _,record in pairs(records) do hide(record) end end
  end})
 end
 toggle(main,"Enable ESP","enabled")
 toggle(main,"Team check","teamCheck")
 toggle(main,"Boxes","boxes")
 toggle(main,"Names","names")
 toggle(main,"Avatars","avatars")
 toggle(main,"Distance","distance")
 toggle(main,"HP bar","healthBar")
 toggle(main,"HP number","healthText")
 main:AddSlider({Name="Maximum distance",Min=100,Max=10000,Default=3000,Round=0,Callback=function(value) settings.maxDistance=value end})
 toggle(effects,"Skeleton (R6 / R15)","skeleton")
 toggle(effects,"Off-screen arrows","arrows")
 toggle(effects,"Glow chams","glow")
 toggle(effects,"Material chams","materials")
 effects:AddColorPicker({Name="ESP color",Default=neutral,Callback=function(value) neutral=value end})
 effects:AddLabel("Team check OFF: all living players, including teammates")
 effects:AddLabel("RightShift: open / close")
 effects:AddButton({Name="Unload CrackHub",Callback=cleanup})
 local aim=window:DrawTab({Name="Aim",Icon="crosshair"})
 sniperAim.controls(aim)
 local weapon=aim:AddSection({Name="Weapon report",Icon="target",Position="right",Collapsible=true})
 local reportStatus=weapon:AddLabel("Aim report: not collected")
 weapon:AddLabel("Metadata report for weapon setup")
 weapon:AddButton({Name="Start aim diagnostics",Callback=function()
  local ok,err=pcall(startAimScan)
  reportStatus:Edit(ok and "Weapon metadata collected; Copy aim report" or ("Scan error: "..tostring(err)))
 end})
 weapon:AddButton({Name="Copy aim report",Callback=function()
  -- Finish an active recording first so all observed shots are included.
   local cached=env.__sniperAimReport
  local report=type(cached)=="table" and cached.placeId==game.PlaceId and cached.text or nil
  if (type(report)~="string" or report=="") and type(readfile)=="function" then
   local ok,value=pcall(readfile,"SniperWeaponReport_"..game.PlaceId..".txt")
   if ok and type(value)=="string" and value~="" then report=value end
  end
  if type(report)~="string" or report=="" then
   reportStatus:Edit("First: equip AWP and Start aim diagnostics")
   return
  end
  local clipboard=setclipboard or toclipboard
  if type(clipboard)~="function" then
   print(report); reportStatus:Edit("Clipboard unavailable; report printed to console"); return
  end
  local ok,err=pcall(clipboard,report)
  reportStatus:Edit(ok and "Copied. Paste the report in chat" or ("Copy error: "..tostring(err)))
 end})
 weapon:AddLabel("Equip AWP; Start aim diagnostics; Copy aim report")
-- Persistent small menu button; drag with mouse or touch, tap without dragging to toggle.
local menuButton=make("TextButton",{Name="CrackHubMenuButton",Size=UDim2.fromOffset(54,54),
 Position=UDim2.fromOffset(14,160),BackgroundColor3=Color3.fromRGB(35,30,45),BackgroundTransparency=.12,
 Text="CH",TextColor3=Color3.new(1,1,1),TextSize=18,Font=Enum.Font.GothamBold,
 BorderSizePixel=0,AutoButtonColor=true,Active=true,Modal=false,ZIndex=100},gui)
make("UICorner",{CornerRadius=UDim.new(.5,0)},menuButton)
make("UIStroke",{Color=Color3.fromRGB(170,120,255),Thickness=1.5},menuButton)
local menuDrag=nil
local function viewportSize()
 local camera=Workspace.CurrentCamera
 return camera and camera.ViewportSize or Vector2.new(800,600)
end
local function clampMenu(x,y)
 local size=viewportSize()
 return Vector2.new(math.clamp(x,0,math.max(0,size.X-54)),math.clamp(y,0,math.max(0,size.Y-54)))
end
connect(menuButton.InputBegan,function(input)
 if menuDrag then return end
 if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
  menuDrag={input=input,touch=input.UserInputType==Enum.UserInputType.Touch,
   start=Vector2.new(input.Position.X,input.Position.Y),position=Vector2.new(menuButton.Position.X.Offset,menuButton.Position.Y.Offset),moved=false}
 end
end)
connect(Input.InputChanged,function(input)
 local drag=menuDrag
 if not drag then return end
 if drag.touch and input~=drag.input then return end
 if not drag.touch and input.UserInputType~=Enum.UserInputType.MouseMovement then return end
 local delta=Vector2.new(input.Position.X,input.Position.Y)-drag.start
 if delta.Magnitude>=8 then drag.moved=true end
 if drag.moved then
  local point=clampMenu(drag.position.X+delta.X,drag.position.Y+delta.Y)
  menuButton.Position=UDim2.fromOffset(point.X,point.Y)
 end
end)
connect(Input.InputEnded,function(input)
 local drag=menuDrag
 if not drag then return end
 if drag.touch and input~=drag.input then return end
 if not drag.touch and input.UserInputType~=Enum.UserInputType.MouseButton1 then return end
 menuDrag=nil
 if not drag.moved and window then window:SetVisible(not window.Toggle) end
end)
connect(Input.WindowFocusReleased,function() menuDrag=nil end)

 local info=aim:AddSection({Name="Current game",Position="right"})
 info:AddLabel("PlaceId: "..game.PlaceId)
 local held=info:AddLabel("Weapon: --")
 for _,player in ipairs(Players:GetPlayers()) do addPlayer(player) end
 connect(Players.PlayerAdded,addPlayer)
 connect(Players.PlayerRemoving,removePlayer)
 local nextFrame,nextInfo,lastWarning=0,0,-math.huge
 connect(RunService.RenderStepped,function()
  if destroyed then return end
  local now=os.clock()
  if now>=nextInfo then
   nextInfo=now+.5
   for _,player in ipairs(Players:GetPlayers()) do addPlayer(player) end
   local character=LocalPlayer.Character
   local tool=character and character:FindFirstChildOfClass("Tool")
   held:Edit("Weapon: "..(tool and tool.Name or "no Tool equipped"))
  end
  local currentCamera=Workspace.CurrentCamera
  if currentCamera then
   local aimOk,aimError=pcall(sniperAim.step,now,currentCamera)
   if not aimOk and now-lastWarning>5 then lastWarning=now; warn("[CrackHub aim] "..tostring(aimError)) end
  end
  if now<nextFrame or not settings.enabled then return end
  nextFrame=now+1/60
  local camera=Workspace.CurrentCamera
  if not camera then return end
  for player,record in pairs(records) do
   local success,message=pcall(updatePlayer,player,record,camera)
   if not success then hide(record); if now-lastWarning>5 then lastWarning=now; warn("[CrackHub ESP] "..tostring(message)) end end
  end
 end)
end,debug.traceback)
if not ok then cleanup(); error("[CrackHub Sniper] "..tostring(problem),0) end
