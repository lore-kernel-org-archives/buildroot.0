Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F7F606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 15:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hfO+hL3s;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=awF5mT5d
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8781480DFF;
	Mon, 30 Nov 2026 15:08:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e9pal76uwSKQ; Mon, 30 Nov 2026 15:08:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 64AF280D10
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796051300;
	b=hWzQpKQ9xj1kVj3Q8ugUTsFwZKaZdt24IqadR7xt5W5EUKixAYfx5wGSODMtXdeicIxY
	 cKX4g4nOwH9rsey8GL64nm5KVu6nqax+AT8N3vrYEOWe8qcOoYvDk2QXGc6xmq6WmzlgK
	 /Fcv+slde/HC1G0Uzv4xyZHJWtBjLqRTdPRaHXmyo4HGwKmdZ8U5kbQus+soxKGvtfwyP
	 4U1Eddbk6ORGQxqUhB5ICZea5M5xrprV1zPOYK2iAU50G79FbaFNsxrl/BQrqlUzAdrMZ
	 64CUWwob+00fhdUIjeuP5lw6ok8+dGh1JtdJw1K8GVsHobyBHHGOi9jYp1e+ESvfcjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796051300;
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
	bh=QQuQ/zLD068cRTis55bIb1/ylzGF5h4lbACCVzrDam4=;
	b=KWGajOkhwluVaTw1IGLqLrVxP5sOMGMeMCpik/mxTfUrAkPQNdljwzy7ZXlyEs9Y8wge
	 QXvUvN4y2l3Rl9KLzMyflPEbSqOHlEuy6lCmtxGvF0jqhcZvDba7HJM+G3M48uSlb8UD1
	 +CsXECdgdRhxtVGzI993dld8qjb0OwW5m8Uhoqbxgx7mNNdVNPYEPOeXTE9j7+BfmQgWB
	 5W6O4cYu3OdTsxjliWBY2+F5hCm8wStnJnmkT28uwAFwjY7IkstgaLnXBdDY9SaH+gCub
	 8m1QzuUjPw3CfBIE9J4LDOOgugGz4ZPkaCJoa+1KFrg8u86yUvxv1pHOhkR/ZAFIm0g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796051300;
	bh=QQuQ/zLD068cRTis55bIb1/ylzGF5h4lbACCVzrDam4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hfO+hL3sQKJgyxJdcrqDtMxcQ5ENJ7OBhmw3RqUsljf2nPPiqt5aTEMLrjCsEz+qP
	 YyHfEfuXVOxmbdb2dRdIRCFjUprxNGEmgWVhnSrH4d8YibgAo3ekh/uuhD6H68fG/O
	 Ee7VaAnCAPMaF/5/hQuyPw68u/Dkp1qJ0zoLS8XLP8VOCgLMPSqnAGUEBwKtoBuO0Z
	 tmfLAXumG8bH3lhIlVZgjRXxOtK+GX+nM+UQjzdGg1Y9SzXNmYHkHCqhA2JnNUslNf
	 YQlvfNRUnOUoYP+Vvxvedyob7JX0kdohU2mhMO+wRmbw5kx8AvbzBG9Lgy+eNij318
	 U9mIi8IVqzKJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 64AF280D10;
	Mon, 30 Nov 2026 15:08:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 388DD373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 15:08:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1E8D760708
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 15:08:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uJ7lvZgz2pTD for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 15:08:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5C55360754
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40d::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d40d::1;
 helo=sy2pr01cu004.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=awF5mT5d
Received: from SY2PR01CU004.outbound.protection.outlook.com
 (mail-australiaeastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5C55360754
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 15:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b7FGD5dLx+c6uIIqi9G6gR88kSBg1AoC2TeB6Yustn8=;
 b=awF5mT5dwJZAz6DBO63aloQwS11NT7jn3zIyXpZLFbJAJQ492mZy7nJMYxfLK+19Lnk+wRicmaUegtFNhXu4v/mSvtVCE6ztv6ikuIhiP4dvDotUKqSHakMQ5wfe9bMVqAt/9kE2shf71xuPyDV4h7xJmBcbL8suoHslBdkNo/HOBx22yjb5JIanZpmySsGeuniXDVxGVy+cqvUL8X1b7Yc5zpbOKSAnsV7sKl/EyIv25xhf2wTFLg+mojCCfdkvRNpkVPtTzGqydyDJS04bCO246FBkXYTZ3jwye6c9YjhOLGxx4bt+6uNE70heAVWrNpVG/lGnbsS1QgUFJnAEMA==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0103.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:262::13) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 15:08:09 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:08:09 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261130095900.2656857-25-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
 <20261130095900.2656857-25-giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 23:07:48 +0800
Message-ID: <SY8P300MB004143403CA74D576A200623B54E2@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=452; i=tfx2001@outlook.com;
 h=from:subject:message-id; bh=BuDTL03Y5eadSW+Fh0DZsT6TR4gCcO295OF+VKCzIIY=;
 b=owEBbQKS/ZANAwAKARwPraXT/AvaAcsmYgBrDZFNLj+6jCO970i83nPyGSA/Qoiu9iWm+EOnR
 RxbagNRMGmJAjMEAAEKAB0WIQTM77vWq2MBMkgGqAccD62l0/wL2gUCaw2RTQAKCRAcD62l0/wL
 2pikD/9WFwhfKxo7rDcYEabTRKOvohSPrETQryyhxf5jQjXBQdgGjskrXVPyVWpEvCFJ7bjaNvw
 3xsp2cZocv2L4VKU8TY5pfkgra3I7vsLjvzXnqIf54IvXNKIUHE9DwxD/ggDjZdaML4sIyigOnz
 EyQTagbH2rg/T5iz4Y0ZQclbEpPJLDKa0ws45Ms1/36oyjUXkjMNh38Y1d4dZED6E2v9ldNogNT
 0vj3ob+lqRxnbYfPjrOihJvVDTDm/yIVb/ztOONvTLoWe5qrDkD5iI9mg+jB34DY7x5oJ5uvI5D
 gtz06x60DL20afQOp24f0oPmfYalgq4FyodDQ5zcrZ740R2OcJXhFJZfyBxRwASNtfRvaPgi0jE
 Jm2gSZtXv8CR6e3KftNcrOuZtBBoImGclYEhuZmfvsfcuvZ9ffrQFm0DTU2mbKkekSwbP0BQs2m
 gerHXnthrT1+cziiJgGDcvcf/p2eDBRgh20Xhr8rGjt6oBdNlXzZGmY3P++ieQXIt/FeDb4nGtw
 P9PYXosl2g8si1gPxtloTSh9kMfNfLqMksWLgzF1wraWqXfb936xWAi9gjWvdOX46ywd9AK0T2g
 NVGqVeNRh3IwggtkmENadlmu8lvp7ht18C+yVUq7UTQ57fcyCUlLsjH0SXEaWp/QdkfXb48MEB8
 AD2J1haUY1F1rig==
X-Developer-Key: i=tfx2001@outlook.com; a=openpgp;
 fpr=CC1554EDEAE6C2E309538CB2EEA89BD13554CA50
X-ClientProxiedBy: TP0P295CA0031.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::12) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <179605126895.635335.7853709173458056235.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0103:EE_
X-MS-Office365-Filtering-Correlation-Id: 92858e19-2744-4474-7da5-08df4ef3be9a
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|8060799015|19110799012|260925184616899003|15080799012|51005399006|12121999013|24021099003|24121999003|5072599009|6090799003|22091999003|25010399006|41001999006|23021999003|40105399003|26121999007|440099028|26104999009|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?NUdCTTVhVkZuV3M3WFd2YkNIaHpaNDF2VHZHeTh1RmRvclVpNnBSWk5leUVP?=
 =?utf-8?B?K2l1amNwejNSL0IwRDRLRUl2c01ZL3FxdGpMWTlQbndxSHZxOE5ETjZVN3Mr?=
 =?utf-8?B?anZVdlA4MmJSSUlNMVJaWWhlTGdyMmNLQ3BHdDZFVkVYSTdGOHNPbnc1anRG?=
 =?utf-8?B?akgwODlZdjRSYUNjUitHT2lnd2UyR0Y2NlQrQmM5c3hlekZWUEI0VEdDb09a?=
 =?utf-8?B?d2NJU0NQcFM3UHI0bjlEaDdLQnE4OERwRnFlNTFwQzl3RXRyZkMxaWg1a2dF?=
 =?utf-8?B?WStaYVl3TWJta0J1T0lvZkRiTFNWOERpL2pOWGxaaXBhL25LOFZYZWoyQnBD?=
 =?utf-8?B?b2tUYnRPQ2U5REhOQXp0d0dTTkUvUE9PK0xmQTUxUnJyb3UwWjZNNG9vNnFu?=
 =?utf-8?B?cEdhQVhTYTVCeTd0VGlvNEo0bHVMN2ZUdjBYbjhOUklMVXlrdDY0VDVrMDZa?=
 =?utf-8?B?QlZCL1prRko3d1pNQWlMdHhKQ3ByVGxsTk5uWk45blNaU0Z6c3Q3VHJyUTEv?=
 =?utf-8?B?Um8rM2VMeEJVcXN0d05LRWxMMzdnZENMYkJJVG1LZFlodXNLY0pMQmErNm1Y?=
 =?utf-8?B?cCtKT1ZlakpVUWdSR0RtRFdRdWRUNkdUVVpMQ1JzenVqRDVkemI5L2hQdXRB?=
 =?utf-8?B?bUZtT0F1ZkE5ZEhFbHozUmt5NGtjMEpSS1U5UElkdjFuQWNNN2kxaklUTzNB?=
 =?utf-8?B?alBjVjlmck9MejcxRG90bE84TW1vUTZYa1NpUUk3cEQ4ZDBRdFNWVGRMVnB0?=
 =?utf-8?B?VDh4T1pkeWg2QmpjZ3J5WURHZTJaWU9yeDYvTmJ1Ty9YOUhCTUVic3ZUVVhI?=
 =?utf-8?B?d1pUS0dlQ2pNb3FGWmw0TE5zL3kvWTZYYXFQSzZtMjhEVldmWG44YzhYRGc3?=
 =?utf-8?B?VXk0aWpQOVQ2YnZWREltOUpLSDVhS3BQSEJsZCtyeGpidnlDZ3FMZHBva25X?=
 =?utf-8?B?SlFZczdwRUVlWlMyWkplK3BoWHhFSURpTUV3TkM4VHVjN1V4aXpZM3UzRDF3?=
 =?utf-8?B?VWhUMW9xS004UjFYQzFqT2JSUk1pUVhqMmU4bURPa3FTWWo3VUUwem02RFdE?=
 =?utf-8?B?L1VOcFV2eGFiem5ac3FDSEdTRXZ0TEY2QkdUdkFnU082YlBrZkViWlBKNitx?=
 =?utf-8?B?dmxZbjhPNSthUTFBTmhzM1dNUlh5WGE1RVJ5eVRsNzZwZGZZMWVheU81ZzFF?=
 =?utf-8?B?eTkwODJXOVB1bFNSbHdycEhpbmU2SWh6YThtSjUvNTlwQi9pWFRVcGRHekY0?=
 =?utf-8?B?K3MvV3hYN3ZQNTcyMnZNQW9BWGxOMmlUMzkza1ZzMWFTZTk2TGV2QjdyYk1X?=
 =?utf-8?B?TTdtS2k3cWJ4M1NXWnowZEhtaDQzblhGNUFTaENJdjZnaFBaVWNDU3h5SDhU?=
 =?utf-8?B?cThpQStUSnQ3YU4vN1VEZDEvREs3Nkg0YUUvWU93WE5FUFRKTnowc2hOMFdB?=
 =?utf-8?B?YmNoNjVGc25kZUM1SFlOSERoZjRzYnJoSkV0SG83eVdLQzJqYXdsT0ZQS0Fz?=
 =?utf-8?Q?Y0ivpXyO9BxWKoXEpTXU/vQzTsA?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cU5KOENpaXNBM1ExY3V2TktuVTBOOUN0Qk11eEhIUk9VQ0FsR3FxV0t3NVda?=
 =?utf-8?B?QlN0ZHdZa0J5SmJFUVAzekRJNFo3VTdROUZvalBwUDlNRUZhKzBtd0JJZlg5?=
 =?utf-8?B?TWtkN1VzaWNZZm5kSWZLb0Yrcytzb0FNbXZ2ZlR4RzB0STY4U1ltQnpVRWUv?=
 =?utf-8?B?T0x1czE4UEhhcXYxM1RaR3ZjeGwzdlBLYXhqOGRQRnVLRm5IVFV5VW5FTmJ2?=
 =?utf-8?B?RkYzbHdKOTBQa3doTmlJV3UvcWkvRzZuTmtlSzZyNk9MalVoQzQ2cUdvcGth?=
 =?utf-8?B?Mm1NMGd4NExJZ2dNYVZtbUNGa08zK3FKWjhaeEdadDQ0MmkyRGJjYUhtaDVB?=
 =?utf-8?B?QmZpc0RydVpWSlNKTzdvdG9JSW5jUjR4TUcrMytCTUFpWHlDWlp2dlhLandu?=
 =?utf-8?B?Z2t0R0F0SHBKcDZQVFU1dkpJWTg4VklHTkh6a1p6RW9FZ1VPbC9HczVvdjZQ?=
 =?utf-8?B?TlBEdThlbXlyQ2prbFhWZitYTi8raFVGdzNtZlFTamZvRVk0QnU4SmNPR2pP?=
 =?utf-8?B?Um1laG8vTTlxcmRCV2x5UUFjdUZPQUxTOUVCMXo0RWVzUWVNNUhBU1JXVGNq?=
 =?utf-8?B?a0E4Rkh6MTNqYUdEYkx6QnI4ZEZDM1NlK3RyWkk5UGg3b2lUNGRaOWN4bzV2?=
 =?utf-8?B?QVlzL1BsRUdPanhJbHhGV0NWSTIzOEMwbFNEdXI2WWkvQmdDd0gvV2NHNHZZ?=
 =?utf-8?B?TkFFK1ZiT0cxMDc0WnBVVUkvSWxFZys4SDFoSFhqR3lpSXlGQ1VWV241LzRI?=
 =?utf-8?B?TWFob2h6Z0o3R1A3cjdxMitHeFg0Y1FkeGpYS3JIek5OSTV0V0JSbEhKeXZj?=
 =?utf-8?B?dHRvenp2NHhtRCttVWc1VjB3S05hU2hpaXVjTlFOTHJEaEJPMlB4TklQVGV2?=
 =?utf-8?B?dHBIWHczWFRzZmVtSUpiaFUraE43TmlNU05MNitGM0wrZ2FJYWdhZk5qQ2ht?=
 =?utf-8?B?aHR4bC9tT1A2bC9QVmpJdCszNi9aUnFkc0I4YWcyRFl6Mm5HYzlLVnlWQjVZ?=
 =?utf-8?B?SU1DeWJwSE9hUmNRMWpkUEc2N3hmNFc3dGw1aHhkaUxxRG9UZWV2ekJlekNI?=
 =?utf-8?B?Z2FWWW4wUmdtU2hVcFBlNmpKc3U0ZWZNdGJGMCsrK1JSRHJad2YxWmtVa2Zz?=
 =?utf-8?B?Sk5sL0tVc3dnU0JwNFU0clZJK0loSW5lZzZKMHFDcG1vYW1xTWdwOVl1SXVq?=
 =?utf-8?B?WXVVRDMwWEtXL0xVVGg3N0liTlFKMUQwVVo1Y2ZXeDNjaWx0d3VHMzY2UWVz?=
 =?utf-8?B?bmhYQ1NVZkVDWXJDNmJneG9IcFd6QVFqekkwVjZ1MFoxRC8yS2k0VEJJcDFU?=
 =?utf-8?B?VUNxTkVaNlM2aFJINmJraUdmSWxJOVB3RnNMRlh1d3o5ZlJHZkZ2R085L3kw?=
 =?utf-8?B?TE9JczJ1UXZaMElaQ2pDbTM4T1dhUGluRFBsemhHSU9VeFdkNUtKcHA0ZStw?=
 =?utf-8?B?MEIzak1pNHJDNExGWTJ3MEJUcS8wblVucjdiVUVMTVRBQVhQb1E0eENjYzlh?=
 =?utf-8?B?TVJOZWd4UlM4SERwVVJRNThxR29GbEN1UXdiM1ppUUhzWEd1dXhTaUZwbkQz?=
 =?utf-8?B?bXZ3M0dSN2tDZUR0Y0M2dmRCdzZyRkJuZ1BTa3pNK29STVJnQnlWZVlia29M?=
 =?utf-8?B?aWhibDhvYk92NmhoeHlqWll3SHp1YzZCS1dNQWVXN21sL0FYQXNBQnMzT3Fa?=
 =?utf-8?B?ZGNNUi93Tk5wY2RTYkNLcWVmNldUd01INW41Q3hlTC80MER5YUJmTFpUUnBR?=
 =?utf-8?B?ZlVtQmN6T2NYekQ3bmVCL2doR1c5dGdybDFnVHZlWWZHZkZyM2NKMURRQlZj?=
 =?utf-8?B?czUwRnFkWGpDZCtVWUpkNmYwQ3JURWxoYWlkaHBWSk9zZjJaRVlPd01iRSt1?=
 =?utf-8?Q?N8TBIgHlJzkNs?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92858e19-2744-4474-7da5-08df4ef3be9a
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:08:09.4278 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0103
Subject: Re: [Buildroot] [PATCH 44/46] board/visionfive2: fix genimage.cfg
 coding style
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 10:58:58 +0100, Giulio Benetti <giulio.benetti@benettiengineering.com> wrote:
> Fix the check-package warnings:
> 
>  - use the genimage shortcuts for partition-type-uuid
> 
> The generated image is not modified.
> 
> Drop the corresponding entry from .checkpackageignore.
> 
> [...]

Reviewed-by: Fengwei Tan <tfx2001@outlook.com>
Tested-by: Fengwei Tan <tfx2001@outlook.com>

-- 
Fengwei Tan <tfx2001@outlook.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
