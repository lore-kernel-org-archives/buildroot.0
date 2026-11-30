Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ACF606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 15:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oWlQ9YXP;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=hctLKiiJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 407F980DEB;
	Mon, 30 Nov 2026 15:08:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y4aiZxeinQYn; Mon, 30 Nov 2026 15:08:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A709F80E08
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796051304;
	b=SJgO+QBc0rOEyGdVzKawqcoYssYvlP7Raq2/yAZNN4HWa0oqVqnsYKb4s/lWr8+Lq7rn
	 Ww26pGYjmBEble9bdll/E9LWNY2zCXwIHQiQX3tzW3C24bfdkTtH8IzRu/lDz8kKHf2ZX
	 4vqG5RcMRD0+Ehc+ed19FijkY6D7hG6LLTfcTffDlxeyyw6fbGlMDd3JogNtV6JSvzuKK
	 vhLjBsJx6ni0spz8iuwdTA5LAlteknbgpuk3vkxS2kzk4QStYH6tq+Vx2J4zHLmUeO9LV
	 9/wHaqs2y8DrIfWls1P1Wmc8uf+hJNlWxITgRBhjgstQN03nvhMdGToglOz0i1869XA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796051304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:References:
	 Date:Message-ID:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZXVGIWjeebCZGZzqxZzMk2IRjZRa2xTVOdoS9kSk2xQ=;
	b=lG7x50meBGTDL++wfD8ilrd7kUNMPXKBe7kLDjeJdg/YsTV+4LAHZCf25sld1wfriUGV
	 bB1z8Wyy9ftWuUfJbHNy+5oL6+9HuyKIo8LBfDZZgmIfQOS464mA8RiVID4VTNAPyiX49
	 +U8d5KUETeJjxWDP82osyIu3h7YTfyaLpYgRYlK+eIdCBuZXVCanwD9jaLvxe2I0kkPNZ
	 hnLo0h1HL4VpsSQN1OEbbBe14uq873xCqpLAIK7MBh6tFFKxag+5kaxjMLE/9cNmDmO/0
	 bxB8pS3H+0uhcjouDzBy1eaTZThmjWU/eNctHTAoFQJSr3nL4GrxXChBZKHN5hUXuzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=hctLKiiJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796051304;
	bh=ZXVGIWjeebCZGZzqxZzMk2IRjZRa2xTVOdoS9kSk2xQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oWlQ9YXPgKG/D36kL1Cv6gNIWSL4HmHPV1gFu4HT8692gw3UJbjEAToXVOPnNEDJ4
	 VFFNrEsDqfiF+sOCjNGqiaGrxZzmQgSyKrTFRIN8J/aggN0x4aqP+9Gx1vnP1fVfe1
	 hyVOJiao62T98eYiEdsHTC3ZJQB/mCI5X/lYEZM6ze4UB98Rn2ryPNy/6ZcFGQQwXi
	 nms6l+cQAHnV9WlnQKSdXyXdsG9AtlZQIOgbsq2EaTGqvB8pamTQQIfSIFueKxVFLc
	 /LEuJm56loFbt0C8bRDCmB17yYLFxokA8/OK9UPZtYsI0OVDJpXfAb+73udmCrjRfi
	 QrKRI4xueVbxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A709F80E08;
	Mon, 30 Nov 2026 15:08:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C55F2373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 15:08:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B569C809CA
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 15:08:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lyT3Sp44lSZr for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 15:08:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A1BF80AD3
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40d::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d40d::1;
 helo=sy2pr01cu004.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=hctLKiiJ
Received: from SY2PR01CU004.outbound.protection.outlook.com
 (mail-australiaeastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1A1BF80AD3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 15:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=10hMZJqTbQOKPg0AgXOKVREOydM8xTYrJktTZGEFMfI=;
 b=hctLKiiJoIBW+rqfQO/wdLROL/7NuQEaaEaQlhwB0RHrUot9gWCwY7RbM4mb2EFLiT1/vk5LWbtne2j5y3RVNjA3KX10lHGlNjdLd9iYiJ3F9jEwWo7YOUvLPVdVpm6fZNUnr+LisNXfsgictRyYmQSPsN0jT25SX36hS2d6PQPOK1X3SW8qPd8vrsv9CJrrSk73mgsptCdw55whpXJyhu23fRqB7KcAG6LFsZhv0oZE4TwPng31ysBobBWuCwK23XOpa/8/itX6j5hYFg9qBOcYuU50cyaFBNbQK/yRk2KdtaZ+dgKqfXmguIuwvb4IpHTHbZngzllhZyzZhgbEEA==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0103.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:262::13) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 15:08:06 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:08:06 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, 
 =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>, 
 Bryan Brattlof <bb@ti.com>, 
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Marcin Niestroj <m.niestroj@grinn-global.com>, 
 Francois Dugast <francois.dugast.foss@gmail.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Heiko Thiery <heiko.thiery@gmail.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Sergey Matyukevich <geomatsi@gmail.com>, 
 =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@laposte.net>, 
 Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Francois Perrad <francois.perrad.86@gmail.com>, 
 Jagan Teki <jagan@amarulasolutions.com>, 
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>, 
 Jamie Gibbons <jamie.gibbons@microchip.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Kilian Zinnecker <kilian.zinnecker@mail.de>, Joel Stanley <joel@jms.id.au>, 
 David Lechner <david@lechnology.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Eugen Hristev <ehristev@kernel.org>, Julien Olivain <ju.o@free.fr>, 
 Damien Le Moal <dlemoal@kernel.org>, 
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
 Romain Naour <romain.naour@gmail.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, Simon Doppler <dopsi@dopsi.ch>, 
 Michael Walle <michael@walle.cc>, Dick Olsson <hi@senzilla.io>
In-Reply-To: <20261130095702.2521737-2-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
 <20261130095702.2521737-2-giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 23:07:48 +0800
Message-ID: <SY8P300MB0041AE1516B9DDBDDD134D00B54E2@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=20436; i=tfx2001@outlook.com; 
 h=from:subject:message-id;
 bh=zERKqHd6GSysPQu3ITr2Q98wagdilt75rqSMn3d/PzQ=; 
 b=owEBbQKS/ZANAwAKARwPraXT/AvaAcsmYgBrDZFLBqgNP8YAK0a8wFUpN5ylmoPxpkgrf0uWv
 792FM6Xl/yJAjMEAAEKAB0WIQTM77vWq2MBMkgGqAccD62l0/wL2gUCaw2RSwAKCRAcD62l0/wL
 2h/OD/93LbyVK7l1cF9a1sExiWC3kMVzs22keOveIyAzWsBY7rp8ZtCLIYbuSCFTlVHDgJ1gk3J
 i7tDD1SpiHOJHFxgWENQiXzxA9NWF3CJ/MgvKWXT4EjDwiYpMb1u6rwy5DyMdy1/pJoSaITxgRe
 fD0XfUtoFUyYC9n1wnYMbmHnPDZshMSLd5fK+UVdBVpfPWOA1RUgUHd035HOJFudbJkdK4dkm8U
 BFA5p5i5wvvLMDIa7KpDjP1oRpmQbXmcBE/5LXd3fYi95AMeEQXo481VoJo1uk8O8yDzROYWbdW
 H68bXrEmyFrvXFlohUFiiuRMOkj9XIimV3V7N1B906M75Bpij1dAnY0ISdlpi+WmMxoUYq6Q82G
 kiQmLo/sBPrFE417377YNS7xCORxTdDxs4npFF4DX72tgHI6L3mbm8P5a0KOPFMZb0fWmmhCRXh
 9TtljhEEm1VQ+f+w2L3ThdbmaoYVz+Wi6ftiwTaVngADPVY5Sypn5edJRBQQysTTuOoBuMOrsZD
 bFz5qOEScDx4U19oW1zS5U/wK8bLlfhPcoU1FspOhJC+bsbcrudHkzCHk9YY30Ep0zwT99jO6AR
 BLtcxdQj50gnadHmfeVTMDz7I9VtoPCtDJ1+IdKY/sdhwho+oPcnR2YMhyp2cDGkdFqyipKMh03
 dltKbng41FlzFrg==
X-Developer-Key: i=tfx2001@outlook.com; a=openpgp;
 fpr=CC1554EDEAE6C2E309538CB2EEA89BD13554CA50
X-ClientProxiedBy: TP0P295CA0031.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::12) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <179605126894.635335.18203411838707361212.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0103:EE_
X-MS-Office365-Filtering-Correlation-Id: 213ebfc7-51cb-42ab-6aec-08df4ef3bce3
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|8060799015|19110799012|260925184616899003|4140399003|15080799012|39105399006|12121999013|24021099003|24121999003|5072599009|6090799003|22091999003|25010399006|41001999006|23021999003|10035399007|31055399003|40105399003|18071099003|26121999007|440099028|26104999009|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?Y3VzeGNTUGpNWWM5NG05RkZORjdsSUppbXFnZHJsbDdHTHBMZVNQR05VNDBR?=
 =?utf-8?B?ZGQ4cnFjNHVXZW1lbjRBMWZuaC80M0pOaUlIU1NWaWxNbmZIZmcrL3U4eWox?=
 =?utf-8?B?OGltNjF5Ty9EaDBaRkNNWGEwYUVWSkN2QmozTmFROXM0TXFnY3ZjMUlKbXZn?=
 =?utf-8?B?cXRGTmpnay8wMnJHVmM2cWdkYzBkYUlaNDJxOTlTQWprekllZlFZQkcvcFlX?=
 =?utf-8?B?TUpJdWNCTFhhUUk5c2o2ZisrbjRQb0F6c01kckxBeW5jL3BNd3cxVEp5ZzRY?=
 =?utf-8?B?MitMRHNLQ3djYnRHNUMrSFphdTFFRXE5WHQ1QjFSRkhpSlUvaHBYc2pRR3pC?=
 =?utf-8?B?c0lJZEs3cHdjVUZZazM3M3BmZ3ZJTEVKTmVzcVRDSXFKYjdkSFJReWpJejFv?=
 =?utf-8?B?UCtEdVdTVTNMMS9hY013eGpLRjgxWFAxYTF6U0lHRTBaai9Da0pkZGlkZ2pM?=
 =?utf-8?B?TDVSbmZNQXFqM242MlVVaCtaR2htcVV0WUhkUEs2bnRVSjFiUDMrWno1L0Z2?=
 =?utf-8?B?WitPMWgvS0d4VjlZdDl4Y2EwaHBKMkZ4L3FQb1NDZ1NVTEtwc2JuS295NTdh?=
 =?utf-8?B?bi9abk1Gd3JFbUJRRUlOeHoyU2oreldZNTBrbk1ZQ1hTVU9SZkc5OG1kUmxh?=
 =?utf-8?B?MjZPL1pqWXU1L1pJd0lVOEdRWjd2UVRHd0dVZ0VZbHZkWDhRWHF2N3pOUzhs?=
 =?utf-8?B?cCtBM09qWUpPOHN2bmdGV0lUN0hTdi90OHBnQXRTdU4weWJYYkFoNUc5aEhk?=
 =?utf-8?B?eVRpNXZmV2h2QUJDMVdoSzVNZ055aUNqaGF1MzYwUE1rN0hGcUphVTJibEYw?=
 =?utf-8?B?Vkk5cmRhNFVMWkI5cXpmSCs3dGRmUFF6cTB1VjV4Z1R1R3ZjWUF2Yys3blhp?=
 =?utf-8?B?bXFNbjdxZ0JQNGtvd0cyM3E3ZHZrZERadk1RYUpsZ2Z0eGhKZnpQMnhzSTlR?=
 =?utf-8?B?eHJwNGU0bjdMQTdXVE96RWlhZDdvdlVpOUxsZ3ZnR3lkNllCclpvWkIrQmND?=
 =?utf-8?B?LzFpbUE0Umx0MkY2V0pQS3ViRWhUR2hCYkZjdkprSTJlUzlSQ1Y0cFoyVmlY?=
 =?utf-8?B?MmlaRFN6KzUzOWRyT0tVcnJ2bmhIY2E5elhoZElQVWwycHRQdWFDbTVMcDR5?=
 =?utf-8?B?d2s1WnBwa04rajU3L0NaZVViVjFVclVRTG1mME80c1hOQnN4eFJkMWdoRzJT?=
 =?utf-8?B?UEswNXhweU91SGFSVXNGS3hMcGxHcExHYm5UTHA3RHp2dTYrSmwyMTAzUWdr?=
 =?utf-8?B?RGJWckM4RUZFNVJpZmZaZSsrenFpUEVydUMxTmR0UTBxcUlqUHd1ZytsVWhh?=
 =?utf-8?B?Ukx4QVNkNFdLTTdzZGYwdGZ0UDdlRUhkT0srZ3hWNEtDNDFuRlA2Y3F5YTZL?=
 =?utf-8?B?UzVIcjE1TlBQbzMwS254QlA5THhLdS9FdFZTRVZJMDUwZllMbUlrQS9IWi84?=
 =?utf-8?B?SnRoRFpjWW5qR2dxLzZ4d1NqSC9McXZnS0UrN0pxTnJLZHBuWGlPTDlpbEk5?=
 =?utf-8?B?MmtrVEtlRG1sR203bzkzcTdST3dBYlhwOEVDMjZaU3Z5bFNIWENueFFFSU1a?=
 =?utf-8?Q?4R4ebJlo9Eq8ijtGt2a88jXHU=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dnZmMVcyMTVabk14L20xZVFzODJIUTBOaytJbVF6WGxxME1uWkhXY21uMmtq?=
 =?utf-8?B?WEhrS1FkUjdLcW9FbEtiNWFHUUdSUkwreE45Q2QreXpOYTZBWUZLQ3JabGZy?=
 =?utf-8?B?cUlGUGNtU1RqNnhURFBEQzAvd1gvU3hyWmtqcitqK2owSDlBRjRvMk00M1hS?=
 =?utf-8?B?RHg2eUtiU2JOWUN1L2lESEd5VjZzRkZFRWg1UzNIbnkzTTU5NjA3bmZDZStD?=
 =?utf-8?B?RDVqVW5zaFJxb2o4MFQ1dHluOVN2RGorQ3lxbVJoQWs5cDFsd2duZVY1eDl5?=
 =?utf-8?B?L2xHTWVuendLUnlxMjdzTkdvZUpuZTBaclZwSUVjczAwV0ljY29ndTRpdDdI?=
 =?utf-8?B?SEM2VXEwdk1sTnh3eE0wOEx6TGdFQ3FWdXF2OWFOa1Y5RmkrY1dnR20xMFhZ?=
 =?utf-8?B?c2FlMXlrNmNFdEtzSVdDdlNpci9RRzJmR3UwVHNEZlIzNUZ4WVo4VWRVQUdv?=
 =?utf-8?B?RzRCY3AvOGZOQVV3cXo1ZkJvbWx5Ry94Rlh2VTU0VXVubXZCWmlaVjhlUnZ3?=
 =?utf-8?B?dXdvOVFsbGY2ekV2aHpnemk0eDgySmpTNTVENUJuU2ZjNHZWK3phdW9oYWxR?=
 =?utf-8?B?RWZkbDNJUjU5SDJpMStHSEd0Ym5hdjJXaFhpYnUxWDhQTkVmTjdTenkxazc3?=
 =?utf-8?B?clBUNW94Sm5keWpwL0MxSVdnUERLcmVYYWtzbzNKbTlLZmU5VXhuVGExU1Nt?=
 =?utf-8?B?eTlPU2orN1BqMVVFWTlWNkJObDM0bHQ1VnNXZzlHUkpXR0o5OExObjNYK2sz?=
 =?utf-8?B?UmEwZGNtWDBOZHBzN2dCem94VXh6WGZteUxrcGVBRjc1S0R4Nm9mMEtkM3ZL?=
 =?utf-8?B?QVZHYW9NZjhCem45SEFFV2FkQllPQXpRcXgwNWhLUktuTUVuRUE5M3ZMaVBi?=
 =?utf-8?B?Qzlha1pIcWRTRXd1a3UwRXFpb3NYc0p3TDBISWQ3cnZmV0NHakp3RzQyUEdj?=
 =?utf-8?B?TnFQbHpQZUNNeDhFY2VUM1dMZyt2UWt6Q00rL1hGY05CQVh3cWU2ajF5dm15?=
 =?utf-8?B?SjZOOWZVeU5tN0p4S2FWYmJrS1ArNFErWmxaUFRoMk9NalhTU1VUVXdhZitT?=
 =?utf-8?B?NDNiR2tSam5WajhTaTNMYXRHVUJjK3ZmZ2Y2L2NqQUpBNDUvYlZjRlVxa2JM?=
 =?utf-8?B?d21mcE42MVNUaDRic29EemhhNVdUVTN3VnpsaFhkSFFITkxYTHFyWGtKQVZq?=
 =?utf-8?B?VkJNRnZkK1cvdFk0Tzl4UFF3aVdObWIrV0ZsRHJsRW85MTRWYmVjTkNzT1Zr?=
 =?utf-8?B?OS9uMVBCaDBXU0dUakljTVk3dUlLMnAvTWZDUmhWMHdwYzcvdmdxc0ZYcWRB?=
 =?utf-8?B?MXc5bUtxY3N1VUlYVVk3MVZRWTFVTDZ1K0lBMHAzNDd1TWdRU3BudENBQUVr?=
 =?utf-8?B?cHAzY1lncVlxaXZRRG1hRWFzekM0dzk4TGJkbWhacFBURDAvL1NoKzNtRHAx?=
 =?utf-8?B?UTNtS2djSEFRendRbGk2dWlNcDFsNnNTTkh2RlUvbVlhcjBtRnBUN0hRUWtm?=
 =?utf-8?B?M1dIdXdybEsyaW5OQlVRMGY4TUYrT2Y0QmxldE5JbVBBQmZEQWhiWmhmWDc1?=
 =?utf-8?B?VXFKMEp5aGwzM0lwSUhtYlZYT0k3aHYvRE1DSU9jK0Z2MXNScGxyeEhyM3pN?=
 =?utf-8?B?cDQwaXloTHhsSFF0Q3lza05Hak1qb25Pa2FoZzhsTHpIZzZWWHFPZ1QxRmhG?=
 =?utf-8?B?bDk4SjQvTmR5a214cFFzVGlRZWR1N3VFRURPa1ZPa01hWmJlanBrY0FWaDcy?=
 =?utf-8?B?UUdEL1ZBZ2d3ck1BRjRPYW9TMDV4SmRHL0FoWmJCcXBjYks2Y3VrZWdSdWor?=
 =?utf-8?B?a29XWXRYZzJrQTBGKzQxdHArMUhYUmFmejVyNy9qYy9hYk9BeWRrRnpOYjNX?=
 =?utf-8?Q?n4Zt+xnL3fQMX?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 213ebfc7-51cb-42ab-6aec-08df4ef3bce3
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:08:06.5501 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0103
Subject: Re: [Buildroot] [PATCH 01/46] utils/check-package: add checks for
 genimage*.cfg files
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The coding style of the genimage.cfg files is described in the "The
> genimage.cfg file" section of the manual, but nothing enforces it. Add a
> library checking these rules:
>
>  - indentation with tabs, according to the nesting level
>  - position of the curly brackets
>  - empty line after a node, except for the last one
>  - one space before and after '='
>  - filename beginning with genimage
>  - notation of the offset and size options
>  - GB, MB, KB units in comments
>  - partition-type-uuid set for every partition of a GPT image, unquoted,
>    using the genimage shortcut when there is one, and in lower-case
>    otherwise
>
> The table of shortcuts comes from genimage's image-hd.c.
>
> Files generated from a template (genimage.cfg.in, genimage.cfg.template*)
> are not checked, since they contain placeholders.
>
> Add the existing files that do not follow the rules to
> .checkpackageignore.
>
> Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
>
> diff --git a/.checkpackageignore b/.checkpackageignore
> index 25c668db54..69891c5c37 100644
> --- a/.checkpackageignore
> +++ b/.checkpackageignore
> @@ -1,48 +1,89 @@
> +board/aarch64-efi/genimage-efi.cfg lib_genimage.EmptyLineAfterNode
> +board/amarula/vyasa/genimage.cfg lib_genimage.CommentUnits
>  board/amarula/vyasa/post-build.sh Shellcheck
> +board/andes/ae350/genimage_sdcard.cfg lib_genimage.EmptyLineAfterNode
>  board/arcturus/aarch64-ucls1012a/post-build.sh Shellcheck
>  board/arcturus/aarch64-ucls1012a/post-image.sh Shellcheck
> +board/arm/fvp-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
> +board/aspeed/ast2500-evb/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.OptionAssignment
> +board/aspeed/ast2600-evb/genimage.cfg lib_genimage.EmptyLineAfterNode
>  board/aspeed/common/post-image.sh Shellcheck
>  board/asus/tinker/post-build.sh Shellcheck
>  board/atmel/flasher.sh Shellcheck
> +board/avnet/rzboard_v2l/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid
>  board/beagleboard/beaglebone-qt5/patches/linux/0001-keep-jtag-clock-alive-for-debugger.patch lib_patch.Upstream
> +board/beagleboard/beagleplay/genimage.cfg lib_genimage.Indent
> +board/beagleboard/beaglev_fire/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase lib_genimage.PartitionTypeUuidShortcut
>  board/boundarydevices/common/post-build.sh Shellcheck
>  board/boundarydevices/common/post-image.sh Shellcheck
>  board/broadcom/northstar/post-image.sh Shellcheck
>  board/bsh/imx8mn-bsh-smm-s2-pro/flash.sh Shellcheck lib_shellscript.EmptyLastLine
> +board/bsh/imx8mn-bsh-smm-s2-pro/genimage.cfg lib_genimage.GptPartitionTypeUuid
>  board/bsh/imx8mn-bsh-smm-s2-pro/post-build.sh Shellcheck
>  board/bsh/imx8mn-bsh-smm-s2-pro/post-image.sh Shellcheck
>  board/bsh/imx8mn-bsh-smm-s2/flash.sh Shellcheck lib_shellscript.EmptyLastLine
>  board/bsh/imx8mn-bsh-smm-s2/post-build.sh Shellcheck
> +board/canaan/k210-soc/genimage.cfg lib_genimage.EmptyLineAfterNode
>  board/canaan/k210-soc/post-build.sh Shellcheck
>  board/chromebook/elm/sign.sh Shellcheck
>  board/chromebook/mksd.sh Shellcheck
>  board/ci20/patches/uboot/0001-mips-Remove-default-endiannes.patch lib_patch.Upstream
> +board/compulab/iot-gate-imx8-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidCase
> +board/coolpi/coolpi-4b/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid
>  board/freescale/common/imx/imx8-bootloader-prepare.sh Shellcheck
>  board/freescale/common/mxs/post-image.sh Shellcheck
>  board/friendlyarm/nanopi-r2s/post-build.sh Shellcheck
> +board/grinn/liteboard/genimage.cfg lib_genimage.CommentUnits
>  board/hardkernel/odroidc2/post-image.sh Shellcheck
>  board/hardkernel/odroidc2/rootfs_overlay/etc/init.d/S09modload Shellcheck lib_sysv.Variables
> +board/khadas/vim3/genimage.cfg lib_genimage.OptionAssignment
> +board/kontron/bl-imx8mm/genimage.cfg lib_genimage.GptPartitionTypeUuid
>  board/kontron/bl-imx8mm/post-build.sh Shellcheck
> +board/kontron/smarc-sal28/genimage.cfg lib_genimage.GptPartitionTypeUuid
>  board/kontron/smarc-sal28/post-build.sh Shellcheck
> +board/lego/ev3/genimage.cfg lib_genimage.CommentUnits lib_genimage.EmptyLineAfterNode
>  board/lego/ev3/post-image.sh Shellcheck
> +board/loongarch64-efi/genimage-efi.cfg lib_genimage.EmptyLineAfterNode
> +board/mender/x86_64/genimage-efi.cfg lib_genimage.EmptyLineAfterNode lib_genimage.PartitionTypeUuidShortcut
> +board/microchip/mpfs_icicle/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase
> +board/microchip/sama7g5ek/genimage.cfg lib_genimage.EmptyLineAfterNode
> +board/minnowboard/genimage.cfg lib_genimage.EmptyLineAfterNode
>  board/minnowboard/post-build.sh Shellcheck
>  board/nexbox/a95x/post-build.sh Shellcheck
>  board/nexbox/a95x/post-image.sh Shellcheck
> +board/octavo/osd32mp1-brk/genimage.cfg lib_genimage.GptPartitionTypeUuid
>  board/octavo/osd32mp1-brk/patches/uboot/0001-Add-OSD32MP1-BRK-device-tree-support.patch lib_patch.NumberedSubject lib_patch.Upstream
>  board/octavo/osd32mp1-brk/patches/uboot/0002-Add-OSD32MP1-BRK-build-config.patch lib_patch.NumberedSubject lib_patch.Upstream
> +board/octavo/osd32mp1-red/genimage.cfg lib_genimage.GptPartitionTypeUuid
>  board/octavo/osd32mp1-red/patches/uboot/0001-Add-OSD32MP1-RED-Device-Tree-support.patch lib_patch.NumberedSubject lib_patch.Upstream
>  board/octavo/osd32mp1-red/patches/uboot/0002-configs-stm32mp15_trusted_defconfig-disable-environm.patch lib_patch.NumberedSubject lib_patch.Upstream
> +board/olimex/stmp1_olinuxino/genimage.cfg lib_genimage.GptPartitionTypeUuid
>  board/olpc/post-build.sh Shellcheck
> +board/orangepi/common/genimage.cfg lib_genimage.GptPartitionTypeUuid
>  board/orangepi/common/post-build.sh Shellcheck
> +board/orangepi/orangepi-5-plus/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
>  board/orangepi/orangepi-zero/patches/linux/0001-ARM-dts-orange-pi-zero-interrupt-triggering-xr819.patch lib_patch.Upstream
>  board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-spi-nor.patch lib_patch.Upstream
>  board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
>  board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-uart.patch lib_patch.Upstream
> +board/pc/genimage-efi.cfg lib_genimage.PartitionTypeUuidShortcut
> +board/pine64/rockpro64-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidCase
> +board/pine64/rockpro64/genimage.cfg lib_genimage.GptPartitionTypeUuid lib_genimage.PartitionTypeUuidShortcut
> +board/pine64/star64/genimage.cfg lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase
> +board/qemu/aarch64-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
>  board/qemu/aarch64-sbsa/assemble-flash-images Shellcheck
> +board/qemu/aarch64-sbsa/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
> +board/qemu/arm-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
> +board/qemu/loongarch64-virt-efi/genimage.cfg lib_genimage.EmptyLineAfterNode
> +board/qemu/riscv64-virt-efi/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
> +board/radxa/rock5b/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
>  board/raspberrypi/post-build.sh Shellcheck
>  board/raspberrypi/post-image.sh Shellcheck
> +board/seeed/stm32mp157c-odyssey/genimage.cfg lib_genimage.GptPartitionTypeUuid
>  board/seeed/stm32mp157c-odyssey/patches/linux/0001-ARM-dts-stm32-fix-stm32mp157c-odyssey-card-detect.patch lib_patch.Upstream
>  board/sheevaplug/patches/uboot/0001-Remove-redundant-YYLOC-global-declaration.patch lib_patch.Upstream
> +board/sifive/common/genimage_sdcard.cfg lib_genimage.PartitionTypeUuidShortcut
> +board/sipeed/licheepi_nano/genimage.cfg lib_genimage.CurlyBrackets lib_genimage.EmptyLastLine lib_genimage.EmptyLineAfterNode
>  board/solidrun/clearfog/post-build.sh Shellcheck
>  board/solidrun/macchiatobin/post-build-mainline.sh Shellcheck
>  board/solidrun/macchiatobin/post-build.sh Shellcheck
> @@ -52,7 +93,9 @@ board/stmicroelectronics/stm32f429-disco/flash.sh Shellcheck
>  board/stmicroelectronics/stm32f469-disco/flash_sd.sh Shellcheck
>  board/stmicroelectronics/stm32f469-disco/flash_xip.sh Shellcheck
>  board/synopsys/axs10x/post-build.sh Shellcheck
> +board/ti/am574x-idk/genimage.cfg lib_genimage.Indent
>  board/udoo/common/post-build.sh Shellcheck
> +board/visionfive2/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
>  boot/afboot-stm32/0003-Makefile-disable-stack-protector.patch lib_patch.Upstream
>  boot/optee-os/3.13.0/0001-core-zlib-fix-build-warning-when-_LFS64_LARGEFILE-is.patch lib_patch.Upstream
>  boot/syslinux/0001-bios-Fix-alignment-change-with-gcc-5.patch lib_patch.Upstream
> @@ -982,6 +1025,9 @@ support/scripts/fix-configure-powerpc64.sh lib_shellscript.EmptyLastLine
>  support/scripts/generate-gitlab-ci-yml Shellcheck
>  support/scripts/mkmakefile Shellcheck lib_shellscript.ConsecutiveEmptyLines
>  support/scripts/setlocalversion Shellcheck
> +support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg lib_genimage.PartitionTypeUuidShortcut
>  support/testing/tests/core/post-build.sh Shellcheck
>  support/testing/tests/package/test_opkg/post-build.sh Shellcheck
> +support/testing/tests/package/test_xen/aarch64/genimage.cfg lib_genimage.PartitionTypeUuidCase
> +support/testing/tests/package/test_xen/arm/genimage.cfg lib_genimage.PartitionTypeUuidCase
>  support/testing/tests/utils/test_get_developers/0001-package-binutils-change-.mk.patch lib_patch.NumberedSubject lib_patch.Upstream
> diff --git a/utils/check-package b/utils/check-package
> index aa10280f4d..f567e735c5 100755
> --- a/utils/check-package
> +++ b/utils/check-package
> @@ -19,6 +19,7 @@ import sys
>  import checkpackagelib.base
>  import checkpackagelib.lib_config
>  import checkpackagelib.lib_defconfig
> +import checkpackagelib.lib_genimage
>  import checkpackagelib.lib_hash
>  import checkpackagelib.lib_ignore
>  import checkpackagelib.lib_mk
> @@ -159,6 +160,10 @@ SYSV_INIT_SCRIPT_FILENAME = re.compile(r"/S\d\d[^/]+$")
>  # in a br2-external tree.
>  BR_DEFCONFIG_FILENAME = re.compile(r"^(.+/)?configs/[^/]+_defconfig$")
>
> +# Match any name containing genimage, so that the ones with a wrong prefix are
> +# reported.
> +GENIMAGE_CFG_FILENAME = re.compile(r"genimage[^/]*\.cfg$")
> +
>
>  def get_lib_from_filename(fname):
>      if flags.intree_only:
> @@ -176,6 +181,8 @@ def get_lib_from_filename(fname):
>          return checkpackagelib.lib_config
>      if BR_DEFCONFIG_FILENAME.search(fname):
>          return checkpackagelib.lib_defconfig
> +    if GENIMAGE_CFG_FILENAME.search(fname):
> +        return checkpackagelib.lib_genimage
>      if fname.endswith(".hash"):
>          return checkpackagelib.lib_hash
>      if fname.endswith(".mk") or fname.endswith(".mk.in"):
> diff --git a/utils/checkpackagelib/lib_genimage.py b/utils/checkpackagelib/lib_genimage.py
> new file mode 100644
> index 0000000000..dc27183cda
> --- /dev/null
> +++ b/utils/checkpackagelib/lib_genimage.py
> @@ -0,0 +1,407 @@
> +# See utils/checkpackagelib/readme.txt before editing this file.
> +
> +import os
> +import re
> +
> +from checkpackagelib.base import _CheckFunction
> +from checkpackagelib.lib import ConsecutiveEmptyLines  # noqa: F401
> +from checkpackagelib.lib import EmptyLastLine          # noqa: F401
> +from checkpackagelib.lib import NewlineAtEof           # noqa: F401
> +from checkpackagelib.lib import TrailingSpace          # noqa: F401
> +from checkpackagelib.lib import Utf8Characters         # noqa: F401
> +from checkpackagelib.tool import NotExecutable         # noqa: F401
> +
> +# used in more than one check
> +STRING_OR_COMMENT = re.compile(r"(\"[^\"]*\"|'[^']*')|(#|//).*")
> +
> +
> +def strip_comment(text):
> +    return STRING_OR_COMMENT.sub(lambda m: m.group(1) or "", text).strip()
> +
> +
> +def strip_comment_and_strings(text):
> +    return STRING_OR_COMMENT.sub(lambda m: '""' if m.group(1) else "", text).strip()
> +
> +
> +class _Structure(_CheckFunction):
> +    """Keeps track of the curly brackets, to know where each line is located"""
> +    BRACKET = re.compile(r"[{}]")
> +    LIST = re.compile(r"=\s*$")
> +
> +    def before(self):
> +        # One entry per open curly bracket: the words of the node's name, or
> +        # None for a list, e.g. 'files = {'
> +        self.stack = []
> +
> +    def track(self, code):
> +        """Update the stack, return the list of entries that were closed"""
> +        closed = []
> +        start = 0
> +        for m in self.BRACKET.finditer(code):
> +            if m.group() == "{":
> +                name = code[start:m.start()]
> +                self.stack.append(None if self.LIST.search(name) else name.split())
> +            elif self.stack:
> +                closed.append(self.stack.pop())
> +            start = m.end()
> +        return closed
> +
> +
> +class CommentUnits(_CheckFunction):
> +    COMMENT = re.compile(r"(?:\"[^\"]*\"|'[^']*'|[^\"'#])*?(?:#|//)(.*)")
> +    UNIT = re.compile(r"\b\d+ ?([kmg]b?)\b", re.IGNORECASE)
> +    ALLOWED = ["GB", "MB", "KB"]
> +
> +    def check_line(self, lineno, text):
> +        comment = self.COMMENT.match(text)
> +        if not comment:
> +            return
> +        for unit in self.UNIT.findall(comment.group(1)):
> +            if unit not in self.ALLOWED:
> +                return ["{}:{}: use GB, MB or KB in comments ({}#writing-genimage-cfg)"
> +                        .format(self.filename, lineno, self.url_to_manual),
> +                        text]
> +
> +
> +class CurlyBrackets(_Structure):
> +    def check_line(self, lineno, text):
> +        code = strip_comment_and_strings(text)
> +        in_list = bool(self.stack) and self.stack[-1] is None
> +        closed = self.track(code)
> +
> +        if code.startswith("{"):
> +            return ["{}:{}: open curly bracket must be on the same line as the name ({}#writing-genimage-cfg)"
> +                    .format(self.filename, lineno, self.url_to_manual),
> +                    text]
> +        # lists can be on a single line
> +        if any(entry is not None for entry in closed) and code != "}":
> +            return ["{}:{}: closing curly bracket must be alone on its line ({}#writing-genimage-cfg)"
> +                    .format(self.filename, lineno, self.url_to_manual),
> +                    text]
> +        opens_node = "{" in code and not in_list and "=" not in code.split("{")[0]
> +        if opens_node and not code.endswith("{"):
> +            return ["{}:{}: node content must start on a new line ({}#writing-genimage-cfg)"
> +                    .format(self.filename, lineno, self.url_to_manual),
> +                    text]
> +
> +
> +class EmptyLineAfterNode(_Structure):
> +    def before(self):
> +        super().before()
> +        self.after_node = False
> +
> +    def check_line(self, lineno, text):
> +        code = strip_comment_and_strings(text)
> +        missing = self.after_node and text.strip() != "" and not code.startswith("}")
> +        closed = self.track(code)
> +        self.after_node = bool(closed) and closed[-1] is not None
> +
> +        if missing:
> +            return ["{}:{}: missing empty line after the previous node ({}#writing-genimage-cfg)"
> +                    .format(self.filename, lineno, self.url_to_manual),
> +                    text]
> +
> +
> +class Filename(_CheckFunction):
> +    def before(self):
> +        if not os.path.basename(self.filename).startswith("genimage"):
> +            return ["{}:0: filename must begin with genimage ({}#writing-genimage-cfg)"
> +                    .format(self.filename, self.url_to_manual)]
> +
> +
> +class GptPartitionTypeUuid(_Structure):
> +    """Checks that each partition of a GPT image has a partition-type-uuid"""
> +    OPTION = re.compile(r"^([a-z-]+)\s*=\s*[\"']?([^\"'\s]*)")
> +    FALSE = ["false", "no", "off"]
> +
> +    def before(self):
> +        super().before()
> +        self.gpt = False
> +        self.partition = None
> +        self.missing = []
> +
> +    def check_line(self, lineno, text):
> +        code = strip_comment_and_strings(text)
> +        closed = self.track(code)
> +        node = self.stack[-1][0] if self.stack and self.stack[-1] else None
> +
> +        if closed:
> +            for entry in closed:
> +                if not entry:
> +                    continue
> +                if entry[0] == "partition" and self.partition:
> +                    if self.partition["needs-type"]:
> +                        self.missing.append(self.partition)
> +                    self.partition = None
> +                elif entry[0] == "image":
> +                    gpt, missing = self.gpt, self.missing
> +                    self.gpt, self.missing = False, []
> +                    if gpt and missing:
> +                        return ["{}:{}: GPT partition without partition-type-uuid: {} ({}#writing-genimage-cfg)"
> +                                .format(self.filename, missing[0]["lineno"],
> +                                        ", ".join(p["name"] for p in missing),
> +                                        self.url_to_manual),
> +                                missing[0]["text"]]
> +            return
> +
> +        if node == "partition" and code.endswith("{"):
> +            self.partition = {"name": " ".join(strip_comment(text).rstrip("{").split()[1:]),
> +                              "lineno": lineno, "text": text, "needs-type": True}
> +            return
> +
> +        option = self.OPTION.search(strip_comment(text))
> +        if not option:
> +            return
> +        name, value = option.groups()
> +        if node == "hdimage":
> +            # 'gpt = true' is the deprecated form
> +            if name == "partition-table-type":
> +                self.gpt = value in ["gpt", "hybrid"]
> +            elif name == "gpt":
> +                self.gpt = value.lower() not in self.FALSE
> +        elif node == "partition" and self.partition:
> +            if name == "partition-type-uuid":
> +                self.partition["needs-type"] = False
> +            elif name == "in-partition-table" and value.lower() in self.FALSE:
> +                self.partition["needs-type"] = False
> +
> +
> +class Indent(_Structure):
> +    def check_line(self, lineno, text):
> +        if text.strip() == "":
> +            return
> +        code = strip_comment_and_strings(text)
> +        expected = len(self.stack)
> +        if code.startswith("}"):
> +            expected = max(0, expected - 1)
> +        self.track(code)
> +
> +        if text[:len(text) - len(text.lstrip())] != "\t" * expected:
> +            return ["{}:{}: should be indented with {} tab(s) ({}#writing-genimage-cfg)"
> +                    .format(self.filename, lineno, expected, self.url_to_manual),
> +                    text]
> +
> +
> +class OptionAssignment(_CheckFunction):
> +    ASSIGNMENT = re.compile(r"^[\w-]+(\s*)\+?=(\s*)(.*)$")
> +
> +    def check_line(self, lineno, text):
> +        m = self.ASSIGNMENT.search(strip_comment(text))
> +        if not m:
> +            return
> +        space_before, space_after, value = m.groups()
> +        if space_before != " " or (value and space_after != " "):
> +            return ["{}:{}: use one space before and after '=' ({}#writing-genimage-cfg)"
> +                    .format(self.filename, lineno, self.url_to_manual),
> +                    text]
> +
> +
> +class SizeNotation(_CheckFunction):
> +    OPTION = re.compile(r"^(?:offset|size)\s*=\s*[\"']?(\d[^\"'\s]*)")

Would it be worth also checking other size fields in the flash section,
e.g. pebsize, numpebs?

https://github.com/pengutronix/genimage#the-flash-section

Just a suggestion, could do it in a separate patch.

-- 
Fengwei Tan <tfx2001@outlook.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
