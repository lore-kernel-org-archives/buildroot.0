Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E9B606A6BB
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 10:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YGr8fREO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A39882120;
	Wed, 16 Dec 2026 10:26:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QxaloqR9yAd2; Wed, 16 Dec 2026 10:26:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 42C0482094
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416763;
	b=kPvz9Vx7XGesR4wODNdCnwZKZmRMFEALrUXgz+KkWPzXLIHs0o9LARRePxqxF13Q4pvq
	 mXi2c7C8yitpAtyIiDFqQTB6b0awkSnrx+QIdnKabqJVbVlbsHNgO74Q48dTX+JkolH2y
	 vlJEXqZsIbMQVIFYz0hlKewzgxQFW98IWV7Rr5pTxNnT5/QOYjYGimU+tp+SsllFUN+di
	 0v7TXX1AWMmh3rCZPtJpdj+AnCiyvvtcda5Nl6znNJyQevQ6pAiWTrmczKipkcQzfF3iJ
	 Pv8u2PUNjSqdzgLeMGdRPoP8QTZzmeQGJzf88csSiaKmGGqKD8cTgrXlXSPw39YPfbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416763;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:CC:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9JRpObpEWohJTYReJUKYYTu+f+Sp/m0yMV+EjUkzelA=;
	b=PR9DHCoxrEt/cDQs50Txauji1cNbYf9rNHxODx0JApffuuiYiP8hNGMAqkdtc5vFcSl+
	 biO5R3So/e94NL5XEH6F94lfcdcCnd8d+DIFuwiFLckvWu0qmx7JSG1oW7Sd7CLaWmz8E
	 tSJ1sWyOG2GlDLm/Q5Q8a6WTo0/AkA+d5ijjZlMv3IQsFcnhh0rzG/vh9bnJNP97EloH4
	 B4boK+gegaKU1Jc2HGWG2QnArbv/y5UfV9GBZ0hGYcpohHpXTJTR8hextcgdFXFJJM/PC
	 6SPX10YhkWB6smpbFRmwKoq/GWr7KHZ1fw/R9VPuD2kSBbsaiPugv94jLU9iCZqpE3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797416763;
	bh=9JRpObpEWohJTYReJUKYYTu+f+Sp/m0yMV+EjUkzelA=;
	h=To:CC:Date:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YGr8fREOjgYdzLqXJSeXFpgmJiVZ0QbDz2SGrrc8kgNBJSROR0O1KsC06lkD+L9Im
	 p2++I/8vTxErunklGAmsrxskM34+iH5SJh40rkqimLI81xHk0jWtoPBzr5ecfMnbZZ
	 p/Z4VrKbe/Ig0wX4ihqIb5c5xWO9WisEtpRPN5rWY50F4ETnehIMNh+jbNeV8RpwbK
	 Vriae7AyPobvAGQZ1VTdgxwQGzsDX/g+DXnPi+W8g5ADyAgUCecOG93CfUQ8t1A6t1
	 21iIArgN4Tky61+isSQdyh+j8ijPcXdr4/QihtM1OLYWBMvEdOPfnPZjhXaPfEZ6zB
	 kggeW/SI357mA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 42C0482094;
	Wed, 16 Dec 2026 10:26:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DAE781BF
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:26:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CCEB360DE0
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:26:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K0pzNjg4rHPh for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 10:26:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BA2086064E
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c007::2;
 helo=mw6pr02cu001.outbound.protection.outlook.com;
 envelope-from=neal.frager@amd.com; receiver=<UNKNOWN> 
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azlp170120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c007::2])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BA2086064E
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:25:59 +0000 (UTC)
Received: from BL1PR12MB5032.namprd12.prod.outlook.com (2603:10b6:208:30a::12)
 by CY3PR12MB9631.namprd12.prod.outlook.com (2603:10b6:930:ff::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 10:25:55 +0000
Received: from BL1PR12MB5032.namprd12.prod.outlook.com
 ([fe80::3c13:eeb6:d9ef:c95d]) by BL1PR12MB5032.namprd12.prod.outlook.com
 ([fe80::3c13:eeb6:d9ef:c95d%3]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 10:25:55 +0000
To: Peter Korsgaard <peter@korsgaard.com>, "Simek, Michal"
 <michal.simek@amd.com>
CC: "buildroot@buildroot.org" <buildroot@buildroot.org>, "arnout@rnout.be"
 <arnout@rnout.be>, "luca.ceresoli@bootlin.com" <luca.ceresoli@bootlin.com>,
 "thomas.petazzoni@bootlin.com" <thomas.petazzoni@bootlin.com>, "ju.o@free.fr"
 <ju.o@free.fr>, "brandon.maier@collins.com" <brandon.maier@collins.com>,
 "romain.naour@smile.fr" <romain.naour@smile.fr>, "romain.naour@gmail.com"
 <romain.naour@gmail.com>, "Erkiaga Elorza, Ibai"
 <ibai.erkiaga-elorza@amd.com>
Thread-Topic: [PATCH v2 1/3] boot/xilinx-scmi-server: new package
Thread-Index: AQHdjHWiLonzXjSVE0GNX/DmSkDBmrdfcAXMgAAGYvA=
Date: Wed, 16 Dec 2026 10:25:55 +0000
Message-ID: <BL1PR12MB5032F46FF044F82750A6F3E2F05E2@BL1PR12MB5032.namprd12.prod.outlook.com>
References: <20261215092107.1194159-1-neal.frager@amd.com>
 <87pkv1pms9.fsf@dell.be.48ers.dk>
In-Reply-To: <87pkv1pms9.fsf@dell.be.48ers.dk>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-16T10:24:41.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR12MB5032:EE_|CY3PR12MB9631:EE_
x-ms-office365-filtering-correlation-id: 170f7a84-0550-47eb-295b-08df5b5ef804
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|56012099006|4143699003|38070700021|18002099003|22082099003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|10067099003|41080700001;
x-microsoft-antispam-message-info: vTxG11KY4BarUg21w+ljz/iFV4n/uZM0e/oEV9NIKkcByNk4yC3jRzwB025gkDRn19x5sNn93Ip6zWGcpUQhSREAtuhbq6fKn5OE7/ZbCTWeZPF2L/+QYEbYDa1FDckWntZ8/Wa3HuVytN5/n30nMPn75Ckv7AaEx8r18edgaTqRgviJ5H3kJfQP7hFaRGuIkrZqCOQDZt8jROD1vaBZrWfPYnzJdKNDcPNSsmoEIIeQoKihQh2cS8EClz8dZpNmpv5o5gl3bJMprZ+WKO5YDUIg/nPcsmkYyGsmdBzx1NVKmbuW/njoSm6faPBcLvI79RlcNPmgi86TxcRJYPZAjCoLyUlUhUO1lyfBa22AbQ9ORcUk81honkX7uritqi/5CYKUR/UggHW9DmtWfUiHtewoE3TkzW513MQajpIDn41eBRlz8HHrlPesEFVL6v19IOMtIGZRnapmWTlFl3g9oa2o7svC8dbyl4zlgijKGuWC8v3wy1XGvFMSEJYtLfq0yrTT5XJQ+z2l2POVt0/q6qsOLnQPmN0Vjqn+qRhLW1zp/593oDybQnOBtLOMFfgC9wh0tvAossXblOEpyVoeEFRHx54CRb5/TSxyqOB9EcsmsNTIY3KdBJkP88n1FH2ZcCqZBfQDP45pZC/osH2aWGUZsFe4Wg1qtaUDmbaPFmEI0rz6ZzhiVbTjLcLXtACIPMVGPQMAc6YNGVEAwQFtQxpKgtYALkKnecKFMp13iSDFWL2V+Pcx9uetRDL8xj9qxpXjQ4uGn6jJ3IV9YzQUNw==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR12MB5032.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(4143699003)(38070700021)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Cl8OuZru8l2Vzr2e//S+snWNvsa4WJy8F7Bb3T3OPFLVQMnc+Q0d4TvVdGYU?=
 =?us-ascii?Q?itBEspJu+7oPEiPE973Fe2wOD+FNlGK+uiDWXP3prHXq54R1Aw/TQK/iHJZG?=
 =?us-ascii?Q?EQkw/U/PJzmB92cu17RF/YV5edVn3OtsIN9si7wAIoo1l4ZdKXrJaanSnueE?=
 =?us-ascii?Q?grvwMYFF7Rrd189Z+VsLiouvCOcwiSLo1NSqfNMpG1g2AUlGdcQDmceaw3ao?=
 =?us-ascii?Q?1W2u87YpVDIE1X/1eU88qYZQXbrk9VaG0CMuRdL66pegM11Ri4xpKwOcdj0O?=
 =?us-ascii?Q?fRsR2le/KRon5qKZgYor9wgwzmmsFb49O4ZaVx8Jy8kprNFY3lGNDCntHla2?=
 =?us-ascii?Q?StO9Wd8tuqnxsUbCRsEWrI05ZXXwGJYAT4vppxAXhtKQFzQ+0YGokfnBdbXS?=
 =?us-ascii?Q?nGBFF45y1MWf/FI/FE5Ili2hC2+YOCXpupm2smEl8vq/azGifUE9RdGDyPE4?=
 =?us-ascii?Q?zHVuL5sDYA4wcy/Vma5zzkilwVTSv9eQT4CBg1jsWtH0DLyELKbCNhNKht8D?=
 =?us-ascii?Q?HJ74Gcqcv7upXdqp15WlyJOHkvjVYImHmmgfqmkLFALc/Q97y4hRBETPrRs5?=
 =?us-ascii?Q?w6oKWXdjkPAJI6HOBEakqRuEd8eZM2smBBfhBuQ9dMYNYu5wKfD+Lv43g1jY?=
 =?us-ascii?Q?w2pOYlhAV2Gqfi5bEqu6Ri9GDEkI/yIYeAyB04w9h0jGzbLU34GOJF53qlRs?=
 =?us-ascii?Q?V6RssY8MG7FFztcc4YTM2ez3UOse5c2cC+ihMgT+18jbd+MelrVJNWmCIU4Z?=
 =?us-ascii?Q?xgvzh+AyXkanN0DIEPrQdNf81dk59d6na1kyNOxvyI9R/zUcur6Iu0SYQ4ig?=
 =?us-ascii?Q?dN9LWLeamMDd6Vz08q2Jc81UQF7O/QL5luThFel6YpLaTRsSk4OJN/ziu1nW?=
 =?us-ascii?Q?ly8vtb6JDe2dkf4zNytdlqNzosKJ6LGlilDfcEzsffwLQAOKewl2rCe54tCr?=
 =?us-ascii?Q?8sAalsANGRWpub/Ic4fPQUR0JqoaZxbilz8ypr8i3LexsOOVei8sTUpvfn9t?=
 =?us-ascii?Q?HSxGpC8+MwLldRwFmTMEq13OFNhYJiJoH8Xo59eDwoIIsAcYsbK7lNBsrew/?=
 =?us-ascii?Q?f99XEF+xWCFfH8IqrBo0ttGtfqMeN2jgD9jgaAOXhnkuslcV/mK54YZB2NKX?=
 =?us-ascii?Q?LN9LDAmu1S7PwyIPDyefoLw12VP96oZIIjnsBTa3UB2s+Y0frQxVNuEKYojv?=
 =?us-ascii?Q?dZ/c24csnwzKg24i0FMT0rkN6UlZwMYztezVeXEpSL9vjOUe3m0krHJ15FYi?=
 =?us-ascii?Q?gXDpAAqmIyX1PVFrm5Gx3rRJpy1gKzv2UFOLyOWxzQTqw/gHs4NhL6NtGhaP?=
 =?us-ascii?Q?JSwjTau0haR5uzuTdawFRT08aA1EAt/Tt80OZo0mDb6n9TYhLMNhM+kJOpxI?=
 =?us-ascii?Q?6azX5GO4TunucQSpIyNNduDp/xxdMy64NeNxD3GUheFUB7zsa4GixeKkvpeM?=
 =?us-ascii?Q?F51SKYUx3XOnGTAY6GfFFajL5eVU66TF3Gs+9bYtJcYOesyVKA27/7CTWJ42?=
 =?us-ascii?Q?gLuudc3+F5Iy3DiKQWcxTBbbPGihHnkMONVfFTKO2vKGqveT0yFvRDXDry5g?=
 =?us-ascii?Q?+FICWVI/NnwNLYpW9/C3SBTYLH6dBDdtPgZvsnv17ZDSwvjR7nVOqZZva4Hq?=
 =?us-ascii?Q?H9UEOGLJxSoCm395pJ6IPrRaymNTS/+bBFNqF/Z/WHEN1f3w952akbe0bUKa?=
 =?us-ascii?Q?hfmpzpRc5CAcWVuisaFXF7l99b9ihp+svWlSkuuDrNLWDNry?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5032.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 170f7a84-0550-47eb-295b-08df5b5ef804
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 10:25:55.5662 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KNP3EX0MfQqidGpE+HsKJX3AN3ZgPgKA8OZDWmrPl71glbzgk8jle+ZMi2YmEPTB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9631
Subject: Re: [Buildroot] [PATCH v2 1/3] boot/xilinx-scmi-server: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: "Frager, Neal via buildroot" <buildroot@buildroot.org>
Reply-To: "Frager, Neal" <neal.frager@amd.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Hi Michal,

>>>>> "Neal" == Neal Frager <neal.frager@amd.com> writes:

 > Xilinx Versal2 devices add a new SCMI server feature to the
 > arm-trusted-firmware. Add a package to download and extract the
 > Xilinx scmi-server sources to be built with the arm-trusted-firmware when
 > building for a Xilinx Versal2 device. Starting with release version
 > xilinx_v2026.2, u-boot will use this SCMI server by default, so it needs
 > to be included in the build.

 > More information about the scmi-server can be found here:
 > https://github.com/Xilinx/scmi-server/blob/main/README.md

> So SCMI gets handled in TF-A on Versal2? How are requests from the
> R-cores handled?

Could you answer this question?

 > Signed-off-by: Neal Frager <neal.frager@amd.com>

> Committed after adding a DEVELOPERS entry, thanks.

Thank you!

> --
> Bye, Peter Korsgaard

Best regards,
Neal Frager
AMD
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
