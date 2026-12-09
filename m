Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98908606A32F
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 14:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SaV1pifx;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=uw2Lu9C+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBE80608D4;
	Wed,  9 Dec 2026 14:03:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SZWK_zRWQos0; Wed,  9 Dec 2026 14:03:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3C943607DC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796825010;
	b=bSx8sIfT6aTpUnKkjO+Bgj+oLj0tEjiZAzDpR8ITasTAF2rHeCHShWGaHGNO3/g7zo7N
	 bZYMj6YJS9XtWBdvlLAFIlxHqFP9IHdQXAN0sYd+xpLnmRyxha6T1paaUhqt7j79lp2mS
	 Ijqpl0ZwoMcxnR9ISItXqMppbhTSlOjapv017r0sZdVvKRZLJRZnMEipANF8ocTrK4gbg
	 1Tsid8fenyH4zE9gLP8LJ+QqyfnU5OtnG0y1nDqSvPUK/87u34qO7KiqGKKoQMegHzYAA
	 8pea/qiG50OrPAYLDRyjI8nBpa9DPr3ZD8ogc34VMvlECUr+9TJvPR+lgR22/XW5+aQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796825010;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:To:
	 References:Content-Language:From:Cc:In-Reply-To:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=zgLVSpiTvH2FrAwPPR4ANLO5EytQLwatomzVLNGkELk=;
	b=nj/bxr/j0BjXk8eyOgCE09/n9prTklSuAYIAJyMgyuireWIRo6EgZjtlLsO2eTjeuEty
	 JBBhktftpXyKAOL+fT0hT8H7v9Je233yotGAmEED1AoJJGKLSOjNxerJ09Z8YeIGo87W9
	 f2KY5J5oHycdklATQlL9/Ln1oqGzThnX6gQiBrvFhlzEB4OfeRnR6F8Wqduz4W6xDLJT0
	 OeiOvcWHrsSEd0ceTzSNqGqWIhZA0eE6PNGzvd0HFnptHDhAj8C7k6mYgbqB412m0KMPy
	 c2tftCSYyOtSksFC7JVRO2Gy9pNCbxgHI3hNt2W5Zb0aCcrzeVwd2PL1OGdGohVYL0Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796825010;
	bh=zgLVSpiTvH2FrAwPPR4ANLO5EytQLwatomzVLNGkELk=;
	h=Date:To:References:From:Cc:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SaV1pifxmXBgrpYMyNCt9KByAhLXIN4ZcQbpYg+a4sMwfTgh1MKfexJ0CI1AqW/sZ
	 dwPLLKqmpAo6nNnXiHUkjF+ID1envIEANd8lL2Z8f/FymsOFKw8ASedxMsEYKBl1Lb
	 l+cMQHIpYRyV/UFFh1U8zHwR7Eyb1WAqzg74LSSfBIsTSQ9cpt+MfY8HlgMA0VfQs3
	 TSszFGmEf/pqf6b+sX+VImO7CEHTVxj/lE/rWz3xB8aPpCG94EckeiqDlEm5Q203wC
	 Uaga/fILNe3tUJvEBUU+TDbuLaeQw8WB14E3vP85tNujKMpQ2G8fUxdOrAl5RtVzH1
	 4L+wv0E7isuFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3C943607DC;
	Wed,  9 Dec 2026 14:03:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D5B904DD
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 14:03:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C73C340103
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 14:03:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vqhlsNRuiOtH for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 14:03:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C9FE940076
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40d::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d40d::2;
 helo=sy5pr01cu010.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=uw2Lu9C+
Received: from SY5PR01CU010.outbound.protection.outlook.com
 (mail-australiaeastazolkn190120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C9FE940076
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 14:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e7B7i+zbFhaDI0vakxBvmniQ1/7IoEkBgd/jGV0rPiY=;
 b=uw2Lu9C+RT7/b4V3HvyOYFCjjTmT4486UhB1erF1ka/m0X+WCmufbvoyIU77Nh1QAJD1U2V15cI7ODjMfSgrFNc/244XmaDbNYW5CqxFBDhl1nGQjbsjHwCv08S8UmygnXJFWNboDbrL5U+afLKaGuUrK5sqHapVcnYXbdJTVSsE3+J+U1MCsr8CaMOXoyi8qvFzHywWIufCkBhVVn1TInOdfs/6kKjuzocJZthZ3a4szuhsE5YaSCZjFvPsqyOFbwhoDO27MpzJfRTUPow6UWpf4HurUcqKbyRe6Kie3Ig/jxE8azS5yJwEUO0r+e8tlzbVKWpzvpHWXmD9TJ62OA==
Received: from MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:21e::12)
 by SY9P300MB1529.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:2d6::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:03:19 +0000
Received: from MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM
 ([fe80::9d6:c1b2:a1e4:5ceb]) by MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM
 ([fe80::9d6:c1b2:a1e4:5ceb%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 14:03:19 +0000
Message-ID: <MEUP300MB00459C962FEF6C7AB2295BB1B5552@MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM>
Date: Wed, 9 Dec 2026 22:03:14 +0800
User-Agent: Mozilla Thunderbird
To: Marcus Hoffmann <buildroot@bubu1.eu>
References: <20261209132954.1096396-1-buildroot@bubu1.eu>
Content-Language: en-US
From: Fengwei Tan <tfx2001@outlook.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261209132954.1096396-1-buildroot@bubu1.eu>
X-ClientProxiedBy: TP0P295CA0003.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:2::9)
 To MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:220:21e::12)
X-Microsoft-Original-Message-ID: <8727b72b-344e-4822-b471-291957188ccc@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MEUP300MB0045:EE_|SY9P300MB1529:EE_
X-MS-Office365-Filtering-Correlation-Id: 218a06f7-7acf-4f1f-dcf6-08df55fd2d4e
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|41001999006|5072599009|6090799003|22091999003|15080799012|24121999003|23021999003|24021099003|8022599003|19110799012|8060799015|25010399006|26104999009|440099028|3412199025|4302099013|10035399007|26121999007|3071699003|1602099012;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?SloveTRjN3NiNDVHWm5XaXpKM0Q1TVdWN2F2NkcyYy8rMWxiQ1BuNFdDM1pX?=
 =?utf-8?B?Wmowek9NNTVjUVMvYnl0S2R3VEQyaVpVazhwdSs0OVZjd1BrdHEyM3hkZFFH?=
 =?utf-8?B?NVBUS3BMVWk2MSs2cTU0U3JWVHl3ZFd4R1RMem1yWHBNR1puZXFRcDQ0and2?=
 =?utf-8?B?NTQ0RXhIcDVDY3lrV1hxNURqcS84WWVHRnR3bCtYbzkwZEpoMWQzVzYwTlhj?=
 =?utf-8?B?bHJZOTBtRFNFNWRZUmtEU1QzTlFSVDFadWxxSVorS0s5TlZFZHRlTmhaOStE?=
 =?utf-8?B?SGx6dlFoUDRLcGcxTThvWjR3U2pOQW9PWFQ5dW5iR0JWSTBSVjFVQ2VMQjlW?=
 =?utf-8?B?K1c2OE1UMUlqT2F1TnhGNDVOVWlpZUMxWWJEZnZEdEU4c3VSaUNhWlI3R2g1?=
 =?utf-8?B?T0Y5SVJSSXJoeTU3Zm5LT3dEVmkybVI1MVVWbDRpQm9xR2pRVm93cjk3aGlz?=
 =?utf-8?B?NTZwakEvK1A2THp0QmhDbXBrbEJlQjJZeWhFQkVGQ1VLVk1CcEthOFUvSDVq?=
 =?utf-8?B?RjF6NzI4MGJ0WStSQU5Bcm5wdCt4L3RRdWdXWFBrYzBreURob0RNZ3hxajNs?=
 =?utf-8?B?Wk9sdDNUVXQzRGFhMU9hZE1vLzVYcnF0YnpIalFlcmUwTTZ3RTRxTTkvemI2?=
 =?utf-8?B?dWhzTXp4clUrMDRpSzA5T1pGSnFGWGFhSVNSdjgvQWJUdlVia2Z5aitNWWVz?=
 =?utf-8?B?SkNBMXgwbFBSL2hKZGQ3a0ZibDVRQWRGOEZVUjVjQmdnbVQ5VGRqZnJKQk1I?=
 =?utf-8?B?M0p6RXJyWmFQUVVjQnUvYXk0dlBkWHVRbGdQU3R4QzVUeWFEVWQ3ZTVxcGg2?=
 =?utf-8?B?WGREa0ZvSEp4YnNvY1NZNVVoQWVHWFZXeHlxemo5dURQZTdoMWg3M3pINTlM?=
 =?utf-8?B?SER6ZU1nazZuYlAvVy9raDhjN0xIUnRRMTVoWkVtOStqalhHckgxc3VrM09R?=
 =?utf-8?B?SEtPV3VWMElYUDhFU05OUFZLVEZJQW9iNmlMRWllSGthYTYyQVR5cjRSYVJm?=
 =?utf-8?B?OHdsSitvNitLTVBqYWw5RS95ZFJZYXdiWEgzZDYvTnYxRU9HenJXQU9tY0xF?=
 =?utf-8?B?QncwTkhyKzhsYVNUbEYwTGJWSmtITnIvN2J2VUVpbGgxQlFUTDBIVVJpM01G?=
 =?utf-8?B?KzFZL3NmbGVKT1J6WENLakQ0cE5MWXJQMktDUy9zdmJtSXQyQndIS1pWd0hC?=
 =?utf-8?B?RlBnZmZ6Ly9OQ1phb01wclZYbzluV0x5MTFmYytWRmVwc3lhT0RDU0VwSnoy?=
 =?utf-8?B?VjRWV2lXdEhIT3hXNUU3R1c1Zk95MGZUOGFSVkRTVzAzZi9RTGFhK05rM0sw?=
 =?utf-8?B?bUFYNzVHaWFqVXZqM3d2elkyT3E5YUR4NWI5NTZZV2RaL2F5VzNMZkJNOWo1?=
 =?utf-8?B?aUZsV1ZzQmtGV1RmZGJ2RDFEQVVERmg2RHdZOFhHdHh5RXZRb2owR2hERXBp?=
 =?utf-8?B?QnNRc1JPUXR1WnBCbG9RWmttS3NSVGxIR2RwYVFORmNLc1NoV25PZzdBcjNX?=
 =?utf-8?Q?fUNTPzx8vrBD9o/dFO2KhNBZP+Q?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eTIvYzFyaXN4OE94TEhVZnlPRUdTTDluL3RpTFhLMGhhRDNiWWZJWThkRXZr?=
 =?utf-8?B?RHhLWWFGOTc1dXpwTm5KTU5haUxjalc2aGRYM0gzNmQwdkQrdEhXTGx0SXNi?=
 =?utf-8?B?SlpTQmRycGdxMGFobGxUNDhpOEQzZmVsNXMrSUNTa3RlRDkzb0x6YVBqdHFy?=
 =?utf-8?B?OWxCbWtONHlZNEp6aUUwTGloRWpYamgxUldqcitsbmlVdnhGcVpvL3dJV0sr?=
 =?utf-8?B?Z09NZHFMNGtZRFM0UGJPa2VMeTlNODNqZytlVkVBejVMM3IwVjBBR1ZCbGhp?=
 =?utf-8?B?M3hxYzVJUHM4ZWh1QzM4ajRqWmJvUzJDNXFtdzFCcG9NMTh0RkQraXVCRTND?=
 =?utf-8?B?NE1LSS91YUo0NWI1c1lYeUh3R1BOVGlZR0VBSGJDOXE5aXhEM0k4bkhVUVVs?=
 =?utf-8?B?c3I2Tk5obCs5MUErUExJWnUwMnpLRE94cjJrNGZrVDlUY1pvdW1vZWJrTHV0?=
 =?utf-8?B?MGpuRzVJUm42eUJnVFc3SU9pZ2JHd0VONkY0Mm1EazJ0NEhsUWxOa3lZclhL?=
 =?utf-8?B?blU3RldjQ1pYNjN6VWN4SUYwUm9wWEhneXU3NlVYUE9id3kvWjZNWVJzR2NT?=
 =?utf-8?B?bmttWFg5dW00MVdXMkRPYklTR0JLUzhSTjU2eEtnS0kyRDJYREJUeVVGTXJs?=
 =?utf-8?B?bjlMbHh2T1FCVzJPdVI4V1lYNml3ZEdTdFovend3a3hpSUs1emUzVjRkamhB?=
 =?utf-8?B?WkZjdDFTeS9GSFdhTExzQld6dWFlK0gwVURBVGM5TzBlM2lYYlppdG43R09C?=
 =?utf-8?B?bGRDS0gxZ1pSdjNnNkZPSldCNE4zUjZIcHdHSk9Ud0JqSDU4NXg1M1JBUVFM?=
 =?utf-8?B?RTZhcFRTV2JvemNXU1FHQ1lZYURaV3UwSVE5UFVVclpzMG9lcXliWTg1R1hN?=
 =?utf-8?B?UCtFVnpMNFlJQkxLMW1GQlBTaDlta1BiL1IySG92SUFIbUZRMTI1R1VLSG1y?=
 =?utf-8?B?cUxsdnRNRkd1WG1QLzRZVnRQVlcyck9UTUVudVFFdnJiUDZpSTNsZ255ZUlo?=
 =?utf-8?B?aEpSeTJJSS8wL1U5M0trb09US05LZk9mTFdxQld6K2h0WW0wQ3ZQZy8xeVo1?=
 =?utf-8?B?enJlSjNncCtnKzlsVU5qc3k4MWsxNlJ0UmtaTDdFT082eTRDcVh5N3NSTmdh?=
 =?utf-8?B?MjJ6YmhscjJkSUt2VUVvS2x4SFp2SE5pd2ZDWTNpS050T2p0UjJsMFAyTXZC?=
 =?utf-8?B?amd0ODdqZmFldElnNjB2d25KSEU4aGd4OUxiZ2xzYlFhM2VaK0tsOGVwM0hF?=
 =?utf-8?B?MDllcTBEYkhBR2p3SWNHTEVYbDNEYmR4VnpTZGRxRWxGWkNFbm5VbGd1MHNS?=
 =?utf-8?B?aTNOSVNjbi9haWpMUUxWaU9kcy9YRjA2YkN6UEd4WWJuWXVQQWVkQTJ3V1F2?=
 =?utf-8?B?MzF3ak1vaTJuSGtMNXk3UWFQSm43emdhRk1aclZmTjdBNDVoUWtkWHJjTDZk?=
 =?utf-8?B?dmxJem91cUpNZW1VbDF6SzJsbGlmQzJ5Yzg1ZVFiM3VwOVdKTkNuWnYwSGht?=
 =?utf-8?B?eWwrclNBR2VwNGpwbzNTaFVPOTg5TWM4ZXpFdG9GYWRuK0V2MG9uWHFIa1V3?=
 =?utf-8?B?b2VVY2hSTXVORHdCbUVITnhtREZ6cFY3SG96d1ZXS2dTdmt0ZnZqZmgyOUJk?=
 =?utf-8?B?K05pMXZKWi9ydHJaOGNIV2tjTWJFWG9jL0FHcXl1cE5VY05BVWRrSHcyUEhG?=
 =?utf-8?B?Z0g0QmRRc00xcDhLd3dRMm1XeFFBbXlaY0lMWDljTGF2WWJMK2JsWE1tZFkw?=
 =?utf-8?B?YWRKNmJiOEFiVnlPVWpxNzZBUkdlTmdDamtSZjh6NS8rajJsUTQvUkpUMHFs?=
 =?utf-8?B?ZzVDOXZ6YW85MWpYajNlQTBrU2VqOGhkSDNxdEs0em9Qb0JmdnBjbGowMklV?=
 =?utf-8?Q?/FXwU2CzEQxV5?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 218a06f7-7acf-4f1f-dcf6-08df55fd2d4e
X-MS-Exchange-CrossTenant-AuthSource: MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:03:19.1836 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY9P300MB1529
Subject: Re: [Buildroot] [PATCH] package/gst1-rtsp-server: drop libcgroup
 dependency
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marcus,

On 2026-12-09 14:29 +0100, Marcus Hoffmann via buildroot wrote:
> libcgroup is only used in example code which we don't build.

It would be nice to reference the related code in the commit message:
https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/1.28.9/subprojects/gst-rtsp-server/examples/meson.build?ref_type=tags#L38

>
> Fixes: baa771466406 ("package/gst1-rtsp-server: disable examples and tests")
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

Otherwise, LGTM.

Reviewed-by: Fengwei Tan <tfx2001@outlook.com>

Thanks,
Fengwei Tan
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
