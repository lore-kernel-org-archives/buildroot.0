Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F96C606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Y8JNyjte;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JotZMLJC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0EC0680DE9;
	Thu, 24 Dec 2026 17:15:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bI8jheEFHB3Z; Thu, 24 Dec 2026 17:15:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D697280DE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798132522;
	b=JWYtwWWqgSpSdObGuW9C3RmGO0mm5CAWh1m3bv4n+en9gKIUdIvS7Mhu39YdglIKS2vD
	 myl1u5dE1agBpc1G2CdOChYb+ePsczyONKZTjY/83AGmLRgoQtGw6m7PAPchlyXH62JsT
	 EwvYBZT7LJK6dEyIc0wOpI0VS7Ayry6KWaW+XQjYRHXc/33WH9Py+8RuxnXD3A1hDgoTS
	 NdzQ4PGezhyxUM7ndPsrX6ccQWrqJXlyGivjtSC0YMicQ2DQt+KM6ogRtX21D+aBeTypi
	 oRTmKS1l3lH98Rq3m9QkN11fut0k+kFpZAc9McEyRqhsaSGIsI7n6RSPLUre3CCDtHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132522;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 X-Change-ID:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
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
	bh=L99aufaGsqnH+eslkoK4d4WE4Ecc2v53VeJy8eYNp8k=;
	b=tKVenUU3XnRkI+aI39aoiyiUmQOeeCw8SRgTokGYoKHyJOfilVuO0sC0taICV7XkKX18
	 c80aX52BFiB4JjD/9VGWMwyU7PFhd85h4uLU8BfH9euuMOtJ1NxXk1dnrS6u4zWcKcj2V
	 hLt4oPPFcESl6zvh3VBlA2G7aoom7U/Jfr17RUNmkRImAcMhin+9fL43jCO2Z29MgM21K
	 kZWViq+dHTecDRvkBY8D8IODkYDk4BoZy7oKqvBCTKVKJ2XBQCFNLyBeXD/EfPBwqMRtc
	 9pm5P1sn0EeQJS7U5+dTU6dQpMT7F15iKSiU+OLCQpW9JquCSwjcQ6wfaA66UcDpORA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JotZMLJC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798132522;
	bh=L99aufaGsqnH+eslkoK4d4WE4Ecc2v53VeJy8eYNp8k=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Y8JNyjteUdezr17sP+vHx/kA1ZkqGEAgqXAKSjCEQsnyp/+/3J3VPN7qUa/hG05Cc
	 t+3VI9EOocDnXbORU/zaE4zCGjCTen7ZpHFKuaABKhZx0mNei92L1Pvdua8IQ1yejF
	 a/7OffkTPbgzMVfKpGD9kwJKFUBc+P7vQm6xXQGMWY90aB6aB3/ryyoUu3jDMmF89F
	 pGfPX04tOfV/M6zlGxOR1FoUR4v1oCvrg4hUmon1lhU9XuZHqWlrn3ZQPnI9NjPI4f
	 jF8VK0bs3H05nEWjD28yolIqyGACedo8e0cpCXq51NlnKpd65cm0oSJkxLFAKn26Bj
	 nppIrEcceKLcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D697280DE7;
	Thu, 24 Dec 2026 17:15:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 75ED175
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5BC4980DE9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qvhRhE9Egnwf for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:15:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 01CBA80DDD
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=JotZMLJC
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 01CBA80DDD
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=owwirORaJj/ms4wr3vSaPDiarhRg6QygRrU9lKa9yaM=;
 b=JotZMLJCyL5ptOCAKaUE+uTWChaH3mY5xhflPrxUzQM/ZDYWxIVUGsxyIvp2o8A6aeR2npUagcrm8A1by5tYcYn8jGs2OnFGb6zWFPHq55MqCBwib7Kik8vopOoIPCMs5bMFOu5/UqiDLrS5SHpGF0kZMdCSEET3TEFJw+ROUrq4A5MngEgt1RM5e/oB38RHcDhultEyR2vH3ZvX+sFQyldm/CiEeS3o000yLmXlzb5HeTvrDNsHr8vnGTAJGrsieDi52PQlpaMkQrInFnCXEsmqIsD6OOEJOnt0cilzkuEsQe0CcDkqMd49pY+lmGXloSZu/3LDnyAERJNJuvXOLg==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0679.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:292::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Thu, 24 Dec 2026 17:15:10 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 17:15:10 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Fri, 25 Dec 2026 01:11:57 +0800
Message-ID: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
X-Change-ID: 20261224-gstreamer-1-28-10-3c8f91b55e64
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261225-gstreamer-1-28-10-v1-0-cce02d1837f7@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0679:EE_
X-MS-Office365-Filtering-Correlation-Id: f8d2d81a-287a-4ec2-f6be-08df61e17706
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|19110799012|8060799015|8022599003|25010399006|260925184616899003|21061999006|41001999006|5062599005|23021999003|5072599009|22091999003|24121999003|24021099003|15080799012|261223233016899003|6090799003|1602099012|3071699003|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?MjlYSXFxenM0YkR3K3lIeE55VktqeXBlSmgrMGRZdG1OQkdBQmNRV0JVTUxw?=
 =?utf-8?B?d3lUcDU0czBlUHpGdDlMY1MrVUkzbGZiSzFNdWZLZlhpd1FPZ2creHB6WE5v?=
 =?utf-8?B?V0RKNTlQQSt4aW1RMFViZHg3amwrNnZIOXJOV1FLbWhXTlFhOTRSaHl5dnRJ?=
 =?utf-8?B?Y1g4NUtyaFNLZWdLV3hmYkRtV3V6Mi9tdEc5QnFmbTVveElaUVRKTjZMbW9O?=
 =?utf-8?B?R1BOaUdKdHJkempPSld3c05BWGxqNHZDaWRCY0tzeldDZGpTQXFsYUh4Nkpk?=
 =?utf-8?B?QmV6TERlakFXL0Q2cUhFMTFURHBFTnFSU2JibFVwTWJFbUZPUU05b3N5OGcv?=
 =?utf-8?B?b3pXeEhLLzc1Z2tEQm90R3dIdE9FSWI2TTRMaXRIOVBTb0dSUi8xUzM0QnpE?=
 =?utf-8?B?clJMcGtacDIraThjbitZU0liZW5IWTBXdkg3VFUyOFZ5TVl6M2NZbFQzbzhL?=
 =?utf-8?B?a3EyckVpdEVYWStSTVpncGpjUVJyOC9XUitjRmdjM2JOWUN5ZVhlWlRTWjdn?=
 =?utf-8?B?TkMyUVJOVFFYU3IzY2tDNnJ0d0VXY3VqQXdBYkkrcWxJcmN2WE5TaUJ6ZFpy?=
 =?utf-8?B?WlJobmUvMEN0R1pMK1pDSmtUS3Z4SEF5S21US3VOVGpJVnpKT09VenR4V25p?=
 =?utf-8?B?dElwVHZleFVnTUk2dkdrdVpCY2htZnFZV2RyZVNmNUtHaGJxbkFaM3EwSWdI?=
 =?utf-8?B?T3Y5aEV2d1c5bzNrY2lmSFZ3NWxTUUZydEhSY2ZIMG5vcURGai9PS3ZqcFY2?=
 =?utf-8?B?ZUE5Q243dzVKcjI3ZEkzOS9va0tEUXlscU50RlByY0pvb2RvdTlWeXZoS0Fk?=
 =?utf-8?B?VUlBcFFPV09KbjBwS3FFNEd5dzFxSVp2YkRXaEwwbUd2dHpBMEdwdUFhVldm?=
 =?utf-8?B?QVFnclhkUklXWE5uc093b1Fyc1NhRWlreGlSTzFIUnFpVXBHdFh2QTU4RjUv?=
 =?utf-8?B?aUJ6Q0o5K3ZLMlhqRG5waDJVQWh4SGkvYU9Sb0xkMDBWQkRsMEM1T2MyNFB2?=
 =?utf-8?B?WU9MU0tVL3NWVmpUaEVJVUEwQXZtTnQ5TklmaUk3RW4xWWdkR3g2Qm1QWFlH?=
 =?utf-8?B?eFNpREllRWhRYnI5dE9FREpXbjNoMGErTXNrNlg5OFBYMTV3dVNkZ2hjbHNJ?=
 =?utf-8?B?RzBTR2lxZm52ZTUrbEVTbkJoUDVBRUNwUG9hTlVqTDFGcFE0VU1VOC9BRHEz?=
 =?utf-8?B?M3o2YkgzVkZRejNmMjNnU0txQTRjOWVhbFFFQ1hqYUdKYktnWXNqeXVlWkRp?=
 =?utf-8?B?cEgvUHh0Y3dsWngyWGlZblpiUFlXZ1dTazk0SGZPcG5rbS9vU3dCR1l5TzNo?=
 =?utf-8?B?dWpNZmoxaXcrdWsvSGhuK0hIbXBTaXZvbVhyK2R2QXZzWE95T0htcmUzNjgw?=
 =?utf-8?B?dDlEVEhGeldtUTFFaFBhNWR6YklSekZrM2YzU2c5cjRibGsrNlFCaHcrV3BW?=
 =?utf-8?B?Y0M2Y3FxcWVpempldExtU2JqTXRkTXQyQ2pvY1AxVWk0QmowaWI5MkNqM3pu?=
 =?utf-8?B?QUkwRHlYQ3dYV1dWblN5YnFTcGcrQ004OHVGem0yOE80NWlHdStsR3QyeCsv?=
 =?utf-8?B?Y1ZicDVLZ2swUVA5U0tYN2Y4ZmU4cFUydmJpaTJaVFIxd3ZhcHRIZmpQS2FD?=
 =?utf-8?B?TEZHNVM5YkxNTjE1TlZaMEZjNDNiTWc9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SFZ6WWdFbjhHMVp1NTV6TDhiZnZlR09kanVxdE9UM0t6cmNTZTZmMitRdis1?=
 =?utf-8?B?NUdqdDhzUzFzU1E1ZWpMWkxENzV3ZGhkdktLV21tNmEvL0JjYVdvd3Vpb0pa?=
 =?utf-8?B?UHRuN1d4QWNQeE5oM2w0TUltcXZqZCtrMXpoT3NJc0pSdWsxbWowY1lZRlNG?=
 =?utf-8?B?R3Bmb0pyTm9XTW5XbCtNMER1NDVVRHFXWjNaZVYxQ1JjMUpuc1Q4bzBLdk1N?=
 =?utf-8?B?cmZBS001ZVNLYlNRZ3lEYWtTMzhlUllJRG5TRTdicnpMVTZ5aC9ZTVVmditB?=
 =?utf-8?B?MUUxL09xUXJUZGRmZGhja1pDVmF5eERkYS9QSFFMdEoyaThnWlJkQmxYTFlt?=
 =?utf-8?B?K1EyQ3RKcDV3Rm5odzA0QVp4amVOYlFZR2hud0lCWVFSWlk1NVpjMXBaS1ZM?=
 =?utf-8?B?UzJyVzlkS1l3eXczeWp5OWVWcEJmQ2J0U1k5bnhpRCttM2ttTkVFUU04UzdP?=
 =?utf-8?B?b05vU1M5YWxRZ3JIM3Njak54T0xaYzlrcEJhakNZckhuNmE0MysvZFVQcjdl?=
 =?utf-8?B?Z3ZWZzdRemNvcDFPVHV1K2hIWmRKVlhaNlFrb1ZPdGtzVk5qY25sVnRYdU9w?=
 =?utf-8?B?b2R3OU5TUitidXN4TmxNNW10cm1OYzZaN2traSt1UjhVWkI4ZmhLMHN6MEtQ?=
 =?utf-8?B?blo5aEJ1UlhxcXkxQ0VmNjF6cG94VlN6RFJlNTkyWkNveEYvVmYwVUxzMS9z?=
 =?utf-8?B?MUhiRE04UHI0OWVJSXNGVHRtS2EzZlJma0xqckJDWThKdmRiaVYxdDBwYWV1?=
 =?utf-8?B?dGE4Rk5rQVhTRzhsVnRTN2lhOGFyWFpKNkJmV1J1NDZScGc1QThKR25mdXpy?=
 =?utf-8?B?bVJYK1JjREFEU3JJQmxhUWlNTzdtMHdJbFpjM2p5VG9Nd0FUT3NaVWJGckpC?=
 =?utf-8?B?KzYrajczODRvajczU2NIWGtaOThOVm1nb1hjbGNrVTBzTUlJelZWQzJvVU81?=
 =?utf-8?B?ZFUwZ21aS2dwck5kekhLdzlzQnVvWDJMRXdoYkc5VEp0TVplVExnL09sUC9i?=
 =?utf-8?B?NFZlaUZ6SDQyeTc5UU44Z2lrMVpUT0JQWVpiankveG9jMklWVEdoSzRLNVRS?=
 =?utf-8?B?TVdQalVnZFVPb01WOXQrbFpwSHR5U3AyMEo4dzY4bWM1cTlFTFBlODBFeE9j?=
 =?utf-8?B?b3pFMVRWVjZvVG9SMGExUnh1eE1UMUtmLzg3MXgvZVlsbCtFeHBRZ2pjQ2Nr?=
 =?utf-8?B?TFI5Y0xSS1ZkTDRLVjdsQ2hnV0hXcTk5WTNTTTdZeTgrNy9OU3hFZXlnVXFW?=
 =?utf-8?B?N0JTNnNxblFUZE1oR3NocU1jK2FsWGJxS280Y2NoanJONUo5aG9xM0FoNGpk?=
 =?utf-8?B?UTFOY2pYdVNNUUt1dDFnYXg4KzBwQkpWL0hsbnJvNnVka2wvUzlGZGV3bnNQ?=
 =?utf-8?B?S2tGbHkydWFvOWNIYnpXaThPR0l2U3EzVW5UUjQ0Wmp2cGFkb1AxUm1xUUNH?=
 =?utf-8?B?NWNDa3pQTWl6bEtIb1owVSszL0FUendVcWxlSzIzdS84clpnZGcxcmE5M3Zi?=
 =?utf-8?B?Q3FVcW5JVk1zRkVIMW8wcGIvMmJRMGYrUmRkbVN2T2ptQzQzQ2J6Ujd4SHFy?=
 =?utf-8?B?U0tGY0RVRTZjejNQcVkyK1JGWWNoMTdVeE1BM0xUUVg3WE9NdkNpUENMeTVn?=
 =?utf-8?B?ak9MclZoWXV6VVZXU0R0ek1YdmZOTWRtVTZtMDhqdnVUaGdITThMaUJTVlFh?=
 =?utf-8?B?MWtsVUtha0NQdnJWZmxvd2dLcjA3SjNvUFRpMERZUzRmSHc2YTVxWCt1azcy?=
 =?utf-8?B?YjU0b1B4dFpHNDQrMG5NWVg5bmpxUHg2NXFCTTZTbXFNV0VGSGRZSUc2V0Jm?=
 =?utf-8?B?QmltUkkvNXVzNXFkcG9CVXJzODJXMGl6aitmdHk0ektkUDVOSHpSZzN3Vm9i?=
 =?utf-8?Q?nd0GOKYQCA3oz?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8d2d81a-287a-4ec2-f6be-08df61e17706
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:15:10.8707 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0679
Subject: [Buildroot] [PATCH 00/10] package/gstreamer1: security bump to
 version 1.28.10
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series bumps gstreamer1 packages to the bug-fix version 1.28.10.

Fixes the following vulnerabilities:

- CVE-2026-125674 / GStreamer-SA-2026-0102
- CVE-2026-127014 / GStreamer-SA-2026-0103
- CVE-2026-135215 / GStreamer-SA-2026-0104
- CVE-2026-135216 / GStreamer-SA-2026-0105
- CVE-2026-135214 / GStreamer-SA-2026-0106
- CVE-2026-135217 / GStreamer-SA-2026-0107
- CVE-2026-145198 / GStreamer-SA-2026-0108
- CVE-2026-145197 / GStreamer-SA-2026-0109
- CVE-2026-145196 / GStreamer-SA-2026-0110
- CVE-2026-145195 / GStreamer-SA-2026-0111
- CVE-2026-145199 / GStreamer-SA-2026-0112
- CVE-2026-150138 / GStreamer-SA-2026-0113
- CVE-2026-150139 / GStreamer-SA-2026-0114

For more details, see:
https://gstreamer.freedesktop.org/releases/1.28/index.html#1.28.10
https://gstreamer.freedesktop.org/security/

Tested with QEMU aarch64 virt, with all Buildroot-supported GStreamer
plugins and their dependencies enabled. See the defconfig:
https://gist.github.com/tfx2001/a2abc0afbb41bc94409c9b1f368c1f42

Happy Holidays,
Fengwei Tan

---
Fengwei Tan (10):
      package/gstreamer1/gstreamer1: security bump to version 1.28.10
      package/gstreamer1/gst1-plugins-base: security bump to version 1.28.10
      package/gstreamer1/gst1-plugins-good: security bump to version 1.28.10
      package/gstreamer1/gst1-plugins-bad: security bump to version 1.28.10
      package/gstreamer1/gst1-plugins-ugly: bump to version 1.28.10
      package/gstreamer1/gst1-libav: bump to version 1.28.10
      package/gstreamer1/gst1-rtsp-server: security bump to version 1.28.10
      package/gstreamer1/gst1-python: bump to version 1.28.10
      package/gstreamer1/gst1-devtools: bump to version 1.28.10
      package/gstreamer1/gstreamer1-editing-services: bump to version 1.28.10

 package/gstreamer1/gst1-devtools/gst1-devtools.hash                   | 4 ++--
 package/gstreamer1/gst1-devtools/gst1-devtools.mk                     | 2 +-
 package/gstreamer1/gst1-libav/gst1-libav.hash                         | 4 ++--
 package/gstreamer1/gst1-libav/gst1-libav.mk                           | 2 +-
 package/gstreamer1/gst1-plugins-bad/gst1-plugins-bad.hash             | 4 ++--
 package/gstreamer1/gst1-plugins-bad/gst1-plugins-bad.mk               | 2 +-
 package/gstreamer1/gst1-plugins-base/gst1-plugins-base.hash           | 4 ++--
 package/gstreamer1/gst1-plugins-base/gst1-plugins-base.mk             | 2 +-
 package/gstreamer1/gst1-plugins-good/gst1-plugins-good.hash           | 4 ++--
 package/gstreamer1/gst1-plugins-good/gst1-plugins-good.mk             | 2 +-
 package/gstreamer1/gst1-plugins-ugly/gst1-plugins-ugly.hash           | 4 ++--
 package/gstreamer1/gst1-plugins-ugly/gst1-plugins-ugly.mk             | 2 +-
 package/gstreamer1/gst1-python/gst1-python.hash                       | 4 ++--
 package/gstreamer1/gst1-python/gst1-python.mk                         | 2 +-
 package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.hash             | 4 ++--
 package/gstreamer1/gst1-rtsp-server/gst1-rtsp-server.mk               | 2 +-
 .../gstreamer1-editing-services/gstreamer1-editing-services.hash      | 4 ++--
 .../gstreamer1-editing-services/gstreamer1-editing-services.mk        | 2 +-
 package/gstreamer1/gstreamer1/gstreamer1.hash                         | 4 ++--
 package/gstreamer1/gstreamer1/gstreamer1.mk                           | 2 +-
 20 files changed, 30 insertions(+), 30 deletions(-)
---
base-commit: 2b85fd7b3bac9be78421a7f9b84cb4334c121507
change-id: 20261224-gstreamer-1-28-10-3c8f91b55e64

Best regards,
--  
Fengwei Tan <tfx2001@outlook.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
