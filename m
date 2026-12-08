Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7F5606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 15:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Dcq0XicY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8590A605E7;
	Tue,  8 Dec 2026 15:41:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cw7xavVys2kJ; Tue,  8 Dec 2026 15:41:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C7320605EF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744473;
	b=sBR3FvpMdGwnh3rgbucZj7OnZlXUROedBAszEF99m4u+ReRG++FcbwB+833W6Alvqg/8
	 j1dYgG5d0ieceaJT/XvS8VLp0ojDqtrbyAcRU5fOZRYcUxzlPtmQKMt1BFOIb4EZG+WKJ
	 39sxdkJon/vmYskQPhG2c4LpaHsm87zCroX/i512MPeD+U+oq8mk4hK9iV+xt0LUgD8Sf
	 KuEqEjNujvhhZdei5K8IFZdx5agECsCrHKpxgdN4aEM8cU4jr0Iy9RQBTW7D8e4zWu3eH
	 1tfjYRf8CsqNJ38aY6JsyyxQQND0y70BboJp3v2A9TJ0IGU6YuZ8sq0NrmrtnqkxfWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744473;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Received:To:Cc:Date:Message-ID:X-Mailer:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3EgXfASh8SX63lfpQvfn9GDJnxgSIa7TL6ikZKNcXNI=;
	b=HONtXNPSwcsG9/GWki21ZhYYAS3gV3uyj0sxZUM47d2WhidK97C4fjNhst73oG3Jtzjg
	 KJY2FZRoZHkkHn0J0rS1aTk8XLes5HeUls5lGDt0R/DOBxwzSwjkLsfdt1ElxOWSW/q4o
	 MrEmnwcly34ACynD8pKMb1CY9ZeqA5+YThIzPree63u7R1VGocFuJm2TweDFDYuhehY82
	 gE8YUh1gTSBt7UQ29qaQNT7xBPJ3UOtVMRQ5saQ24ybS2rnZ4HF4PjnkSbr0OXSJEaI8H
	 ZSGSm6iNdVwnbYl8T3odAal0QiMb5LFJomOiAwmVrkJTieW5pVcN85Nrkedtiho5IEw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796744473;
	bh=3EgXfASh8SX63lfpQvfn9GDJnxgSIa7TL6ikZKNcXNI=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=Dcq0XicYbC5zHPlNmrx72Nut07c3sxeV+EdIUButKMJ5gNHBDG52WjWWwt3fCfbkI
	 Vzkm34a5ZT7sdWI2PO26i9Ab+Pq9eSUT8O3FsToAQzTHuS9VTVlD0mQEmB6sP6jSM0
	 V+KAyGSTZpD9fUUv0GUxsqdOZ1trUq7ZaTwNko2+07tjbaNDZ78LjLOjjRoWzXZQrq
	 nuT8ZAA7G5tW5HVnjNqLCb9e1pdPRTC34Dr0BkocUlIZoNGOGxhiS2jpR/H2PVXU89
	 OW/jO+9nLVBrSB1YUXD9TRXOBmErnrlSUTX34K2NiMmWhjsGWHs/6amNB5imWYmqu2
	 7ZVL7OuW84aNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7320605EF;
	Tue,  8 Dec 2026 15:41:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A354325
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 15:41:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0002A605EF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 15:41:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wBO7DQQLbWMP for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 15:41:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C01C7605E7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.139.77;
 helo=mx0b-00128a01.pphosted.com; envelope-from=ozan.durgut@analog.com;
 receiver=<UNKNOWN> 
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com
 [148.163.139.77])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C01C7605E7
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 15:41:09 +0000 (UTC)
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
 by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EiaWu936163; Tue, 8 Dec 2026 10:41:08 -0500
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11011049.outbound.protection.outlook.com [52.101.57.49])
 by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jdrqc7e80-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 10:41:08 -0500 (EST)
Received: from MN2PR03MB5213.namprd03.prod.outlook.com (2603:10b6:208:1e2::22)
 by SJ0PR03MB6988.namprd03.prod.outlook.com (2603:10b6:a03:43c::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:41:05 +0000
Received: from MN2PR03MB5213.namprd03.prod.outlook.com
 ([fe80::52b6:8339:c9ae:1050]) by MN2PR03MB5213.namprd03.prod.outlook.com
 ([fe80::52b6:8339:c9ae:1050%5]) with mapi id 15.21.0688.009; Tue, 8 Dec 2026
 15:41:05 +0000
To: buildroot@buildroot.org
Cc: ADI Linux Factory <linux@analog.com>, Ozan Durgut <ozan@ozandurgut.com>
Date: Tue,  8 Dec 2026 16:40:50 +0100
Message-ID: <20261208154051.2206901-1-ozan.durgut@analog.com>
X-Mailer: git-send-email 2.53.0
X-ClientProxiedBy: FR4P281CA0435.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::14) To MN2PR03MB5213.namprd03.prod.outlook.com
 (2603:10b6:208:1e2::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR03MB5213:EE_|SJ0PR03MB6988:EE_
X-MS-Office365-Filtering-Correlation-Id: 784e145b-5d63-43e2-3d10-08df5541abac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10070799003|18002099003|260925022911599003|260925021311599003|260925021911599003|56012099006|261026130827099003|261026140227099003|261021130227099003|261026121527099003|261022115727099003|261022113327099003|261021123027099003|261021121427099003|261022105027099003|261021133027099003|261026135527099003|261021135927099003|261022075727099003|261102123227099003|261028144727099003|10067099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: AsKiWzSg2UIEjUQ7xxT8/EgL4D1uhumlFlc9jQUhWDIcI9xk8AzjaV6h2q4M72Rd36RQfKkQaDy/eOK1FEwjOwEwDP5gxNdsvI+9BRrUINw3xG0nr+MX6KkHgDprMqs6PHIS7Kal7v0BYRhnoy2nNxKw7WNyrOPa/A6jwiM0Wr5lMnCAGxsG5MkcEh+mqLXHMSx6xmEbtAh30GBzi89V1IKkb4NZi2GbTcfv0hEnzpikEBc64WZNRv3NdL1aNz41lYiDgDm36okSBFZB9bS3T1AJyKlsIS/GQXVd5fr13cEltOKqmrTLw+qI0moSPvhgOHbu59OoPnP/8SDXkplW4fd/RDP4nAnPGFRKCccXsNQtVkLlJvalSff7m2xgT+ljkBvF8j2x2WxhO34DoR0lZmrLm8QMuIVwh21uzQM9QRHXji7OV+qMrSY4CT5mvgagiG2CHb/Ua5MzS5a1tJM+Et39rWJTcr2yUrDHWRn4rECoA46gMxXJQOdLvX+VooWAIaHPCaW3lcSdvNbfS5Nn/hA8T70NHx7U+Mrc8ZeRak/71sDD22F2KfrBLyAUYR4U/ANWVHx7BIk2R04dobnkU3gtt2zrY5OgbfnLZI4fBNA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR03MB5213.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(261026130827099003)(261026140227099003)(261021130227099003)(261026121527099003)(261022115727099003)(261022113327099003)(261021123027099003)(261021121427099003)(261022105027099003)(261021133027099003)(261026135527099003)(261021135927099003)(261022075727099003)(261102123227099003)(261028144727099003)(10067099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HWtsoWZTH3osGZ2spLV8BaAkq2gT2QC0cfMjj/aTy3NePLPPSAnQ1aT/zbHy?=
 =?us-ascii?Q?D2/g040cjLtGEqv5bSLZFMXX3mONh0efwW6VNyYc20X6tY3NUw/5oka9trgW?=
 =?us-ascii?Q?2alaC93E6XubKjKOLKPOp38QRqHvaw45GyDfZKUy2uSSC2ZVqSeD76zT3Fyk?=
 =?us-ascii?Q?99oIfj2PwkYKadk79wYg+LPkmgBwJbPaHS/v0hH/jQPfw1gVN/FyzjmWQbjs?=
 =?us-ascii?Q?OVrNYln3aAS+mXC81p2akESZ+ecUYAm8W0u1IQkaKNWHsYigmchyiWnsOzs8?=
 =?us-ascii?Q?A9GhAaxWsvjflUidY7MSkTisgl+dPxdXLt1zsRakZsP0dtzfCgddrE7e1Aoz?=
 =?us-ascii?Q?fy/Y+nhS0ABe8YuGtkw8FKatdAnF+XFI8jL7CdyWXq/8+mIU2TsO5wbqSkxQ?=
 =?us-ascii?Q?0gG0eWusIMrzJ2syKsL+Y/8aeyOQwo2gHmn1pcovvU/vwwD137e19qzV2D2p?=
 =?us-ascii?Q?E1WfcVGK5JV3GuBAW/e8zWEPM1avAeN+OEgrxmAuOW4mGCYyN5mph74oX8JT?=
 =?us-ascii?Q?N8s8Nyv/tv7LG5/HnhujkT9s9jGMj95ZfWZn1U1oaDbvDP5NSRkiA9ze3v0N?=
 =?us-ascii?Q?vM0mShXZDiLSpyW8ntsuPQpFMOmcsaXliq3Yt/O3TdeIlC/wwpoJcKhn6lFP?=
 =?us-ascii?Q?83mABVQRvinA0trmnIeryJTUITyOpHqtwt4L2TtFDhcBcsx7Sx+OiVpOPlPh?=
 =?us-ascii?Q?g5grhFThcImXu7tKjJEyJufRaT7O07xb5zQow4jMDS9z4i5PKHBvveE2WPBc?=
 =?us-ascii?Q?BlC87PA7Q1LkOOQQLsdcAtu8PL9+Oil2MvRZru+nYZD3ADziGTdy7hyCCxUi?=
 =?us-ascii?Q?Ba4e33vjBU3aNtq4TUtUabEU9bmhHi+p61EQIh7KrNpvVhjc0W3Yu7b0fIB4?=
 =?us-ascii?Q?hQnx3PVX8x8M0pXxPpJrMSTR+kCPmktOti+iZ+/pHlr6E9cOpSu6keRdym5t?=
 =?us-ascii?Q?fARuNLEKamHT6746+tjrOTyLUG64pw37CGBt96beQk7yy9aXg2yG98aSYwcl?=
 =?us-ascii?Q?NZM1TA6rw0e0/yUstl3CAU8XRaG1OKyOXNvQXqUpGHkBem1Q0NPkC2CIDxT8?=
 =?us-ascii?Q?bg8J/ITHCfJuo9HHAP1GGtSS5fr+VcfqORFoHNoFcTq8XrzmKIVXIIDkTm68?=
 =?us-ascii?Q?uk/QudJVADbtaWC4DovUyLwrCMy0OQj1vnMCWfip5vWN31PRBbRiKGGo6XaZ?=
 =?us-ascii?Q?aVqt42F1vx/lsFUkf/mUc/rsgl7ex9IUWF/aPhctSUl067gD85X5xe3a087g?=
 =?us-ascii?Q?4mnApvGLLxXTB5jkLkA/4gi67ke8nhjg4qVHzMSm7bh8AyQ/YKC121bimPGe?=
 =?us-ascii?Q?r08yLdzNW8EJyx4AepyqpFZzeE9kDTohjXntirTNN1d9jc5QbV8LHhL7i/IO?=
 =?us-ascii?Q?yQhhveAEHeTtP95jQH7YsXbxYycLnSDD74P+nBVpIGKULE9WQ4de/PGtbfc6?=
 =?us-ascii?Q?aAzDapOCM4fK4uTh28OnMjpxFXwca8SBCHDzCuyMLdSKyLTNAUh26P0gOY1b?=
 =?us-ascii?Q?HVk/3doYcwycML75I0mQzCmFOIjh5cP7s+wczV4hE+0ApGj19WrLdzwTYUXk?=
 =?us-ascii?Q?cL/z9L65Olse4cif4wEGk2oslmOqtHo5UkkOVYc73XORUhFC0J6MqvgL6ozB?=
 =?us-ascii?Q?1Y35oW+3naT0dJckQgHriEfmrJPFXRKxkJJj4sFxh62h1mwoOUoI53jFQLwx?=
 =?us-ascii?Q?Wz7iLQiNhER+wNUmYllj2ETavMVMBBwhvsHy7lUHAoOCRqn4JY8qg9T2WX1t?=
 =?us-ascii?Q?NY5jomuUpCEH0TjoXpdIR1ayrvzX2BtL1Ni/QmFb1kKT0UcMrdRRkg1Gdfzm?=
X-MS-Exchange-AntiSpam-MessageData-1: myr32KYfMQAqVQ==
X-Exchange-RoutingPolicyChecked: lGCDVXeFka46385pFyab6Sb0lWb2RB5e6XloxfdCAG2g6vPsPxiax5KmqwLsYdiBJsZXEBrne74EXPFuGMPJm/AiQyZgpO8FHMCsO15sz02+NNoQmfqDhGk/TUmj21PKZ/3S1mNR4/k4STM0Y/vsDsZPiaJl46OZZkZ4PbdmrbIxWXtPIz14KiHkm50Yj9u+8Q8CB20iCQ4+BoeRD+s1O+5cZMf6qFcMiT63Hpv+elAdXG6oWw99G7f6i/PQwpHwO1YwGRCBVSdAl/576pKnqc5wDXEpazTwwvdxDh2WLBeGO5SMOUL0BwNYq3oRiTMwLFLrBORBK9r8OP4L3GPrOg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 784e145b-5d63-43e2-3d10-08df5541abac
X-MS-Exchange-CrossTenant-AuthSource: MN2PR03MB5213.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:41:05.4105 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k0RZyodLe5ly67NCEI7TSfQF47Ps8+UCqEP9enpnTO42BJG9ELfCukat2Z2i04w+SqL/0p2r2y6zwHN69RBNSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6988
X-Authority-Analysis: v=2.4 cv=XtZvqlF9 c=1 sm=1 tr=0 ts=6b182514 cx=c_pps
 a=DQgCSL4B2z8Pp8IQPtpfIw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22 a=p0WdMEafAAAA:8
 a=gAnH3GRIAAAA:8 a=NEAV23lmAAAA:8 a=noeR-8KTAAAA:8 a=iP-xVBlJAAAA:8
 a=pGLkceISAAAA:8 a=7JEiMzgnAAAA:8 a=SYw588UaAAAA:8 a=We_IxytrfUze_a0qKjQA:9
 a=fI0lz6ezCeo-MIXJbXJm:22 a=lHLH-nfn2y1bM_0xSXwp:22 a=vd1_kts9K467lu_YM9MN:22
 a=fdkPIbIbcyLt7TASzFDq:22
X-Proofpoint-GUID: 8oMw-vKgTYoDizbqCsdUR3bdlR4QJYkZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX1vm4h9dR68oW
 Xq3Id1NLbAshhikoTYTHINpfVaodIgx2H82SmKFY53U5g5i2ufU3ibrVKADcLPujFno4IoZDfo7
 6kXYjjS9a9AeQzBz5o84dl81H5GmBzG5o4G6KVRuGywGqeHMgxNxztNLf7M3Jssoe0gENYo8aR1
 xPObUeWoYbQu29JtMR5JfgmhPSlAfQNc0VQOnmJKV1ll4iS+YJJKKGe5iqy8yVRFTpZPBuvlm62
 0iuu3AlqXeXtIcm0vHQreJvIInIH+H7QbHI7g97ncJiaq3HGT1MDnKFROhNtOy0um+N4P2+xwz4
 gD6J28lyFirbDlA8RV3HmHGeoeFQOq+JQGZbGBAZOk5yDdGaivEndXRliG+zA26tkBCR+mEL8dc
 I2lPRALArMsNivSrOgngmdS1nD4HwQrVuAbF/GJhJp4Ge+FvO2BcMw6UYUCi8e8+wjAs24TrBk1
 IIsnnGTbmbxta5tZHPA==
X-Proofpoint-ORIG-GUID: 8oMw-vKgTYoDizbqCsdUR3bdlR4QJYkZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX4bMUVFX5zKzv
 p1eyjwlbVwj0QU7X5LG7wt1Wlg6I+thEwvbfhhQ/gXtsYpiXYxnspBWDTo3vdC5dUOPbGONkJpg
 UfRGvVRUR0rK9MFU0C5ThiXBC2q/D326XHNQ00/ofVuf0wYqLZOg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 clxscore=1011
 priorityscore=1501 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080055
Subject: [Buildroot] [PATCH] configs/alif_devkit_e8_defconfig: new defconfig
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Ozan Durgut via buildroot <buildroot@buildroot.org>
Reply-To: Ozan Durgut <ozan.durgut@analog.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a defconfig for the Alif Ensemble DevKit-E8, which has two
Cortex-A32 cores and runs everything in place from the on-chip MRAM.
TF-A, the kernel and a cramfs root filesystem with XIP are all stored
there, and no external storage is used.

Neither Linux nor TF-A support the Ensemble family in mainline yet, so
both are fetched from the Alif vendor trees. TF-A is built as BL32
(SP_MIN) and jumps directly to the XIP kernel, using
ARM_LINUX_KERNEL_AS_BL33.

musl is used instead of glibc because the root filesystem has to fit
in a 2 MiB MRAM window and the board has only about 8 MiB of RAM.

The TF-A platform.mk passes ISSI_HYPERRAM_EN, ISSI_FLASH_EN,
MX_FLASH_EN and AP_HYPERRAM_EN to the compiler with add_define(). When
one of them is not set, the macro is defined as 1 and the matching
code is built, but its source file is not added to the build, so the
link fails with undefined references to hyper_ram_xip_init(),
init_nor_flash(), init_mx_nor_flash_dtr() or ap_memory_hyperram_init().
They are set to 0 explicitly. AES_EN is set to 0 as well, to keep AES
decryption disabled.

The root filesystem is read-only, so it is not remounted read-write
and urandom-scripts is disabled. The vendor kernel is built without
CONFIG_INET, so ifupdown-scripts is disabled too.

post-image.sh checks that the images fit their MRAM windows and
generates the ATOC description used by the Alif Security Toolkit to
program the MRAM. The memory map and the flashing procedure are
described in readme.txt.

Signed-off-by: Ozan Durgut <ozan.durgut@analog.com>
---

Hello,

This patch adds a defconfig for the Alif Ensemble DevKit-E8, a board
with two Cortex-A32 cores that boots and runs entirely in place from
the on-chip MRAM, with no external storage.

Analog Devices completed its acquisition of Alif Semiconductor on
3 November 2026 [1]. I work at ADI, and this patch is a first step
towards upstream support for the Alif Ensemble microcontrollers. ADI
will maintain the board files (see the DEVELOPERS entry) and plans to
send follow-ups for the other boards in the family.

Neither Linux nor TF-A support the Ensemble family in mainline yet, so
the defconfig fetches both from the Alif vendor trees (tag
APSS-v2.3.0) and verifies their hashes.

I tested this on a DevKit-E8 board. The image built from this patch on
top of current master (d0d9249957) was flashed with the Alif Security
Toolkit as described in board/alif/devkit-e8/readme.txt.

The board needs the Secure Enclave device configuration to be
programmed together with the images, so the patch ships
board/alif/devkit-e8/se-device-config.json. The readme explains where
it comes from.

The vendor kernel is built without sysfs, so the boot log shows
"mounting sysfs on /sys failed". This does not affect the console or
the busybox shell.

The GitLab pipeline for this patch on my fork passes, including
check-package, check-DEVELOPERS and check-symbol:

  https://gitlab.com/ozan956/buildroot/-/pipelines/3137462903

The alif_devkit_e8_defconfig build job passes as well:

  https://gitlab.com/ozan956/buildroot/-/pipelines/3137462941

[1] https://www.analog.com/en/newsroom/press-releases/2026/11-3-2026-ad-completes-acquisition-of-alif-semiconductor.html

Best regards,
Ozan


 DEVELOPERS                                    |   8 +
 board/alif/devkit-e8/atoc.json.in             |  34 ++++
 .../arm-trusted-firmware.hash                 |   2 +
 .../patches/linux-headers/linux-headers.hash  |   1 +
 board/alif/devkit-e8/patches/linux/linux.hash |   2 +
 board/alif/devkit-e8/post-image.sh            |  45 +++++
 board/alif/devkit-e8/readme.txt               | 111 ++++++++++++
 board/alif/devkit-e8/se-device-config.json    | 162 ++++++++++++++++++
 configs/alif_devkit_e8_defconfig              |  31 ++++
 9 files changed, 396 insertions(+)
 create mode 100644 board/alif/devkit-e8/atoc.json.in
 create mode 100644 board/alif/devkit-e8/patches/arm-trusted-firmware/arm-trusted-firmware.hash
 create mode 120000 board/alif/devkit-e8/patches/linux-headers/linux-headers.hash
 create mode 100644 board/alif/devkit-e8/patches/linux/linux.hash
 create mode 100755 board/alif/devkit-e8/post-image.sh
 create mode 100644 board/alif/devkit-e8/readme.txt
 create mode 100644 board/alif/devkit-e8/se-device-config.json
 create mode 100644 configs/alif_devkit_e8_defconfig

diff --git a/DEVELOPERS b/DEVELOPERS
index 9462f8e5f0..7965711d01 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -26,6 +26,10 @@
 #   infrastructure, and will be CC'ed on all patches that add or
 #   modify packages that use this infrastructure.
 
+N:	ADI Linux Factory <linux@analog.com>
+F:	board/alif/
+F:	configs/alif_*
+
 N:	Adam Duskett <adam.duskett@amarulasolutions.com>
 F:	package/depot-tools/
 F:	package/flutter-engine/
@@ -2669,6 +2673,10 @@ F:	package/openjpeg/
 N:	Olivier Singla <olivier.singla@gmail.com>
 F:	package/shellinabox/
 
+N:	Ozan Durgut <ozan@ozandurgut.com>
+F:	board/alif/
+F:	configs/alif_*
+
 N:	Parnell Springmeyer <parnell@digitalmentat.com>
 F:	package/scrypt/
 
diff --git a/board/alif/devkit-e8/atoc.json.in b/board/alif/devkit-e8/atoc.json.in
new file mode 100644
index 0000000000..d82affd880
--- /dev/null
+++ b/board/alif/devkit-e8/atoc.json.in
@@ -0,0 +1,34 @@
+{
+    "DEVICE": {
+        "disabled": false,
+        "binary": "se-device-config.json",
+        "version": "0.5.00",
+        "signed": true
+    },
+    "BL32": {
+        "binary": "bl32.bin",
+        "version": "2.3.0",
+        "signed": false,
+        "cpu_id": "A32_0",
+        "mramAddress": "0x80002000",
+        "flags": ["boot"]
+    },
+    "DTB": {
+        "binary": "@DTB@",
+        "version": "1.0.0",
+        "signed": false,
+        "mramAddress": "0x80010000"
+    },
+    "XIPIMAGE": {
+        "binary": "xipImage",
+        "version": "6.12.6",
+        "signed": false,
+        "mramAddress": "0x80020000"
+    },
+    "ROOTFS": {
+        "binary": "rootfs.cramfs",
+        "version": "1.0.0",
+        "signed": false,
+        "mramAddress": "0x80380000"
+    }
+}
diff --git a/board/alif/devkit-e8/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/alif/devkit-e8/patches/arm-trusted-firmware/arm-trusted-firmware.hash
new file mode 100644
index 0000000000..ef794caa2e
--- /dev/null
+++ b/board/alif/devkit-e8/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  df95b38c7724600c8e03c215dc7dde8353307573f72aae59c3766b1adbddc72b  arm-trusted-firmware-APSS-v2.3.0-git4.tar.gz
diff --git a/board/alif/devkit-e8/patches/linux-headers/linux-headers.hash b/board/alif/devkit-e8/patches/linux-headers/linux-headers.hash
new file mode 120000
index 0000000000..5808d92afe
--- /dev/null
+++ b/board/alif/devkit-e8/patches/linux-headers/linux-headers.hash
@@ -0,0 +1 @@
+../linux/linux.hash
\ No newline at end of file
diff --git a/board/alif/devkit-e8/patches/linux/linux.hash b/board/alif/devkit-e8/patches/linux/linux.hash
new file mode 100644
index 0000000000..2aee0a4597
--- /dev/null
+++ b/board/alif/devkit-e8/patches/linux/linux.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  44ca85728ddab08da11e2e130e9d7ece0e91a55fc556f9597f0411d70949e05b  linux-APSS-v2.3.0-git4.tar.gz
diff --git a/board/alif/devkit-e8/post-image.sh b/board/alif/devkit-e8/post-image.sh
new file mode 100755
index 0000000000..d455aafe29
--- /dev/null
+++ b/board/alif/devkit-e8/post-image.sh
@@ -0,0 +1,45 @@
+#!/bin/sh
+#
+# Check that the generated images fit in their MRAM windows and generate
+# the SETOOLS ATOC description next to them.
+#
+# MRAM layout used by the Alif Linux reference flow:
+#   0x80002000  bl32.bin       (TF-A SP_MIN, boots from here)   max 0x0000E000
+#   0x80010000  devkit-e8.dtb                                   max 0x00010000
+#   0x80020000  xipImage       (Linux executes in place)        max 0x00360000
+#   0x80380000  rootfs.cramfs  (CRAMFS_MTD, XIP)                max 0x001FE000
+#   0x80580000  start of the Alif (STOC) region
+#
+# SETOOLS places the ATOC table and the image certificates directly below
+# 0x80580000, inside the 2 MiB rootfs window. The rootfs limit leaves
+# 8 KiB for that package.
+
+set -e
+
+BOARD_DIR="$(dirname "$0")"
+
+check_size() {
+	file="${BINARIES_DIR}/$1"
+	limit=$(($2))
+	size=$(stat -c %s "${file}")
+	if [ "${size}" -gt "${limit}" ]; then
+		printf 'ERROR: %s is %d bytes, exceeds its MRAM window of %d bytes\n' \
+			"$1" "${size}" "${limit}" >&2
+		exit 1
+	fi
+	printf '%-24s %8d / %8d bytes\n' "$1" "${size}" "${limit}"
+}
+
+# The device tree name comes from the kernel configuration.
+DTB="$(sed -n 's/^BR2_LINUX_KERNEL_INTREE_DTS_NAME="\(.*\)"$/\1/p' "${BR2_CONFIG}")"
+DTB="$(basename "${DTB}").dtb"
+
+check_size bl32.bin       0x0000E000
+check_size "${DTB}"       0x00010000
+check_size xipImage       0x00360000
+check_size rootfs.cramfs  0x001FE000
+
+cp "${BOARD_DIR}/se-device-config.json" \
+	"${BINARIES_DIR}/se-device-config.json"
+sed "s/@DTB@/${DTB}/" "${BOARD_DIR}/atoc.json.in" \
+	> "${BINARIES_DIR}/atoc.json"
diff --git a/board/alif/devkit-e8/readme.txt b/board/alif/devkit-e8/readme.txt
new file mode 100644
index 0000000000..f60f9660f3
--- /dev/null
+++ b/board/alif/devkit-e8/readme.txt
@@ -0,0 +1,111 @@
+Alif Ensemble DevKit-E8
+=======================
+
+This configuration builds a minimal Linux system for the Alif Ensemble
+DevKit-E8 (DK-E8). The Ensemble E8 has two Cortex-A32 (AArch32) cores,
+5.5 MiB of on-chip MRAM and about 8 MiB of on-chip SRAM available to
+Linux. The system executes in place from MRAM: TF-A, the kernel
+(xipImage) and the root filesystem (cramfs with XIP) all live in MRAM,
+no external storage is used.
+
+Boot chain
+==========
+
+The Secure Enclave (SE) ROM boots from the Application Table Of
+Contents (ATOC) stored in MRAM. The ATOC starts TF-A on A32 core 0.
+TF-A (BL32 / SP_MIN, built with ARM_LINUX_KERNEL_AS_BL33) jumps to the
+XIP kernel directly and passes the device tree address in r2. Linux
+mounts the cramfs image through the physmap MTD map configured in the
+kernel defconfig.
+
+MRAM layout (the kernel defconfig and the TF-A platform code fix the
+addresses; bl32.bin is hardcoded in plat/alif/.../platform_def.h):
+
+  Address      Size      Image                      Produced by
+  0x80002000   0xE000    bl32.bin                   arm-trusted-firmware
+  0x80010000   0x10000   devkit-e8.dtb              linux
+  0x80020000   0x360000  xipImage                   linux
+  0x80380000   0x200000  rootfs.cramfs              fs/cramfs
+
+The 5.5 MiB of MRAM end at 0x80580000. SETOOLS stores the ATOC table and
+the image certificates right below that address, i.e. at the top of the
+rootfs window (6624 bytes for the four image entries and the DEVICE entry
+in atoc.json). rootfs.cramfs therefore has to stay below
+0x1FE000 bytes. board/alif/devkit-e8/post-image.sh
+fails the build when an image exceeds its window.
+
+Sources
+=======
+
+Linux:  https://github.com/alifsemi/linux_alif (tag APSS-v2.3.0,
+        6.12 based, defconfig devkit_e8, DTS
+        alif/ensemble/devkit/devkit-e8.dts)
+TF-A:   https://github.com/alifsemi/trusted-firmware-a_alif
+        (tag APSS-v2.3.0, platform devkit_e7, also used for the E8)
+
+Both are vendor trees, there is no mainline Linux or U-Boot support for
+Ensemble yet.
+
+How to build
+============
+
+  make alif_devkit_e8_defconfig
+  make
+
+Output in output/images/:
+
+  output/images/
+  +-- bl32.bin               TF-A SP_MIN
+  +-- devkit-e8.dtb          device tree
+  +-- xipImage               XIP kernel
+  +-- rootfs.cramfs          XIP root filesystem
+  +-- atoc.json              ATOC description for SETOOLS
+  `-- se-device-config.json  Secure Enclave device configuration for SETOOLS
+
+The ATOC description places every image at the fixed address above
+("mramAddress") and marks them unsigned.
+
+The "DEVICE" entry applies se-device-config.json, the device configuration
+that the Secure Enclave executes at boot, before the application cores
+start. It can configure the firewall, pin mux and clocks, and the board
+needs it to boot Linux. The file used here configures the firewall
+in "open/flat" mode, see section "Open Firewall configuration" of the Alif
+Security Toolkit User Guide (AUGD0005). A customized one can be generated
+with the Alif Conductor tool, see chapter "Conductor Tool Flow" of the
+same guide.
+
+Flashing
+========
+
+Flashing uses the Alif Security Toolkit (SETOOLS), available from
+https://alifsemi.com. The toolkit talks to the Secure Enclave over
+the SE-UART USB port of the DevKit.
+
+1. Set the boot switch (SW4) to SE mode and connect the SE-UART USB
+   port.
+
+2. In the SETOOLS directory, select the device once:
+
+     ./tools-config -p "E8 (AE822FA0E5597LS0) - 5.5 MRAM / 9.75 SRAM" -r A1
+
+3. Copy the images and the ATOC description:
+
+     cp output/images/bl32.bin output/images/devkit-e8.dtb \
+        output/images/xipImage output/images/rootfs.cramfs \
+        <setools>/build/images/
+     cp output/images/atoc.json \
+        output/images/se-device-config.json <setools>/build/config/
+
+4. Generate the ATOC package and write it to MRAM:
+
+     ./app-gen-toc -f build/config/atoc.json
+     ./app-write-mram -p
+
+5. Set SW4 back to the normal boot position and reset the board.
+
+Serial console
+==============
+
+The Linux console is UART2 of the Ensemble, 115200 8N1, available on the
+DevKit's second USB-UART port. The kernel command line comes from the
+device tree (console=ttyS0).
diff --git a/board/alif/devkit-e8/se-device-config.json b/board/alif/devkit-e8/se-device-config.json
new file mode 100644
index 0000000000..292f9a0862
--- /dev/null
+++ b/board/alif/devkit-e8/se-device-config.json
@@ -0,0 +1,162 @@
+{
+  "metadata": {
+    "device": "AE822FA0E5597LS0",
+    "project": "",
+    "external_clock_sources": [
+      {
+        "id": "OSC_HFXO",
+        "enabled": true,
+        "frequency": 38400000
+      },
+      {
+        "id": "OSC_LFXO",
+        "enabled": false,
+        "frequency": 32768
+      }
+    ]
+  },
+  "firewall": {
+    "firewall_components": [
+      {
+        "component_id": 4,
+        "configured_regions": [
+          {
+            "region_index": 1,
+            "start_address": "0x08000000",
+            "end_address": "0xFFFFFFFF",
+            "size": "0x1B",
+            "addr_trans_en": false,
+            "mpe_list": [
+              {
+                "mpe_id": 0,
+                "any_master": true,
+                "master_id": 0,
+                "permissions": "0xfff"
+              }
+            ],
+            "mul_n_po2": false,
+            "ma_trans_en": false,
+            "translation_flags": "0x0"
+          }
+        ]
+      },
+      {
+        "component_id": 5,
+        "configured_regions": [
+          {
+            "region_index": 1,
+            "start_address": "0x02000000",
+            "end_address": "0xFFFFFFFF",
+            "size": "0x19",
+            "addr_trans_en": false,
+            "mpe_list": [
+              {
+                "mpe_id": 0,
+                "any_master": true,
+                "master_id": 0,
+                "permissions": "0xfff"
+              }
+            ],
+            "mul_n_po2": false,
+            "ma_trans_en": false,
+            "translation_flags": "0x0"
+          }
+        ]
+      },
+      {
+        "component_id": 11,
+        "configured_regions": [
+          {
+            "region_index": 1,
+            "start_address": "0x40000000",
+            "end_address": "0xFFFFFFFF",
+            "size": "0x1D",
+            "addr_trans_en": false,
+            "mpe_list": [
+              {
+                "mpe_id": 0,
+                "any_master": true,
+                "master_id": 0,
+                "permissions": "0xfff"
+              }
+            ],
+            "mul_n_po2": false,
+            "ma_trans_en": false,
+            "translation_flags": "0x0"
+          }
+        ]
+      },
+      {
+        "component_id": 12,
+        "configured_regions": [
+          {
+            "region_index": 1,
+            "start_address": "0x60000000",
+            "end_address": "0xFFFFFFFF",
+            "size": "0x1D",
+            "addr_trans_en": false,
+            "mpe_list": [
+              {
+                "mpe_id": 0,
+                "any_master": true,
+                "master_id": 0,
+                "permissions": "0xfff"
+              }
+            ],
+            "mul_n_po2": false,
+            "ma_trans_en": false,
+            "translation_flags": "0x0"
+          }
+        ]
+      }
+    ]
+  },
+  "pinmux": [],
+  "clocks": {},
+  "miscellaneous": [
+    {
+      "id": "LFXO_CAP_CTRL",
+      "value": 8
+    },
+    {
+      "id": "LFXO_GM_CTRL",
+      "value": 8
+    },
+    {
+      "id": "HFXO_CAP_CTRL",
+      "value": 8
+    },
+    {
+      "id": "HFXO_PFET_GM_CTRL",
+      "value": 16
+    },
+    {
+      "id": "HFXO_NFET_GM_CTRL",
+      "value": 16
+    },
+    {
+      "id": "SE_BOOT_INFO",
+      "value": 1
+    },
+    {
+      "id": "SHARED_MEM_CTRL",
+      "value": "0x80000000"
+    },
+    {
+      "id": "REG_ALIASING_CTRL",
+      "value": "0x00000001"
+    },
+    {
+      "id": "PLL_START_WAIT_COUNT",
+      "value": "5000"
+    },
+    {
+      "id": "XTAL_START_WAIT_COUNT",
+      "value": "5000"
+    },
+    {
+      "id": "SE_CLK_SRC_PLL",
+      "value": 0
+    }
+  ]
+}
diff --git a/configs/alif_devkit_e8_defconfig b/configs/alif_devkit_e8_defconfig
new file mode 100644
index 0000000000..8344f41f99
--- /dev/null
+++ b/configs/alif_devkit_e8_defconfig
@@ -0,0 +1,31 @@
+BR2_arm=y
+BR2_cortex_a32=y
+BR2_TOOLCHAIN_BUILDROOT_MUSL=y
+BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12=y
+BR2_GLOBAL_PATCH_DIR="board/alif/devkit-e8/patches"
+BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
+BR2_TARGET_GENERIC_HOSTNAME="devkit-e8"
+BR2_TARGET_GENERIC_ISSUE="Welcome to Alif Ensemble DevKit-E8"
+# BR2_TARGET_GENERIC_REMOUNT_ROOTFS_RW is not set
+BR2_ROOTFS_POST_IMAGE_SCRIPT="board/alif/devkit-e8/post-image.sh"
+BR2_LINUX_KERNEL=y
+BR2_LINUX_KERNEL_CUSTOM_GIT=y
+BR2_LINUX_KERNEL_CUSTOM_REPO_URL="https://github.com/alifsemi/linux_alif.git"
+BR2_LINUX_KERNEL_CUSTOM_REPO_VERSION="APSS-v2.3.0"
+BR2_LINUX_KERNEL_DEFCONFIG="devkit_e8"
+BR2_LINUX_KERNEL_IMAGE_TARGET_CUSTOM=y
+BR2_LINUX_KERNEL_IMAGE_TARGET_NAME="xipImage"
+BR2_LINUX_KERNEL_DTS_SUPPORT=y
+BR2_LINUX_KERNEL_INTREE_DTS_NAME="alif/ensemble/devkit/devkit-e8"
+# BR2_PACKAGE_IFUPDOWN_SCRIPTS is not set
+# BR2_PACKAGE_URANDOM_SCRIPTS is not set
+BR2_TARGET_ROOTFS_CRAMFS=y
+BR2_TARGET_ROOTFS_CRAMFS_XIP=y
+# BR2_TARGET_ROOTFS_TAR is not set
+BR2_TARGET_ARM_TRUSTED_FIRMWARE=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_GIT=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_REPO_URL="https://github.com/alifsemi/trusted-firmware-a_alif.git"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_REPO_VERSION="APSS-v2.3.0"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_PLATFORM="devkit_e7"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_ADDITIONAL_VARIABLES="AARCH32_SP=sp_min ARM_LINUX_KERNEL_AS_BL33=1 PRELOADED_BL33_BASE=0x80020000 ARM_PRELOADED_DTB_BASE=0x80010000 ALIF_TRUSTED_SRAM_BASE=0x027DE000 AP_HYPERRAM_EN=0 ISSI_HYPERRAM_EN=0 ISSI_FLASH_EN=0 MX_FLASH_EN=0 AES_EN=0"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_IMAGES="bl32.bin"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
