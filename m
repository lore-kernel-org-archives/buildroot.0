Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0311A606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p4VeFP1A;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=if5qCujQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C806C80B96;
	Mon, 28 Dec 2026 10:01:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NijhkVL-P7FU; Mon, 28 Dec 2026 10:01:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D7B3480B98
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798452076;
	b=LQCoklLlznvieLUhy/20VcQEsmYqkvMCSCcdcEgIEBd2CO8w14OGM1aaHVbJEt9bUdCo
	 lOQO5AezvF30f1dqZu0UqjwUxcgCY83UOoiAQRTnZ7LHxzPMvgn4cqwmAFMhwqiZ4a8QQ
	 m0Y9IBWH0It5P8iK9fPDvl/EDK+9uoAkqemKQMjEhEBzf6EA80CV8e1JNX4oohIELCzp3
	 mCDD5XXhBxgON5dDTN4lYB8P4wNSQPy2h1Z1Og2nswxCH3YQ/PaAm6JjxpsmTGZTAMLeM
	 obi/f38F8Cmt1r9sxtQ30a4kZbPiYwfoIKlc8wW7EydZ0BEAKzCU3YLzX5FdyKwskew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798452076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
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
	bh=8CVZBxfufTfB2Fn6sl1gT1iM4V4oLcRiEmpeITUzaYc=;
	b=pbfDj2ZX39fnwu7it/nsLdptKhhuQigBrvWKCqsLrpKxFcCyW19PQGX9GKhBZYqrRKsz
	 Dw+aMHjPTJS31pZ6xjyGlm645fqiXI6nwpKvMll46yRlWx3Bnw6Lo4w6SVj8RMNmkeJlg
	 ibgxJphWuFGW1rTaN0u8JIzQwXVKS83Voh8LkMaDKfzIghLA5NNJKiQVtLtmHOS5B4wFj
	 W1GexIOUpwsJAW4yCoit4sf6ayRa9gDjcEYlAgRuImZCDZndCmEZYcdsiI2q89YSLXWv4
	 VPfzt0Q2GTkrKGAKAYi9y1AY126Yf1SGdkVN/7o4R0MiRgra2IEYHd9fA8fUzkROICQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=if5qCujQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798452075;
	bh=8CVZBxfufTfB2Fn6sl1gT1iM4V4oLcRiEmpeITUzaYc=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=p4VeFP1Aqt8GA0mJPuMLLt3KbuRenPIss+k0hyjNoQbHaAjY6Pmvn712T/fgn0aeq
	 u2+j23U4s1RMWWiID4RwwqPIhoQSclZGfMsnOT5s3Vlp6Tr93MSX0TsFVZ2+LLt94y
	 jSRKHbTw/u0LGiJ/R7x3V9AsGZx/g2QA4qbr4TM51KAh7ThWOKS45n7M4uU0zlyiiF
	 o+w7rW4KTzE4s4/2Pp0LizFKWV2XGzvCYaRo8S22vPwsAb6ZUVFtESSZVFroLb0Y7v
	 fe9GVJ5IWBwgicrLFZWFkRfz3MvZzpk3ZpOUwFn2FiUmoUBbdBbyPwrCkoJqug0osf
	 Xai9YvpdYvnOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7B3480B98;
	Mon, 28 Dec 2026 10:01:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0EE7E2A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:01:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E8B3680B9C
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:01:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aiqvD8Vc5k02 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:01:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C968A80B96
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
 header.s=selector1 header.b=if5qCujQ
Received: from SY2PR01CU004.outbound.protection.outlook.com
 (mail-australiaeastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C968A80B96
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LVhaLEy9YfRBfJ9cThimUJSa9/Q3m90MDQWV3kMQlHs=;
 b=if5qCujQgXMTbcKi/CXVRNV2ha8Me3IZd+Tz5T4CqV4RiQ4ZJ7CIx18piRl9rma11rKM4v3F1+CW6yc+CMj94UzrNe3jlLRtE4NLuLfU8MTyaAlmYQ7VNbz414/r+m8JEZqU7uG1xvbev3ICIvwWkomC0yMam/6y8oCSE+AmUt/b1TItaS0qgfsUuvhSssBrbmTqPskwHxJmsfcIuIk6Qso+HguWQaX3S8BTjnYYDe4Eiiqi5k1AW73hLi1h9/OMzi9IhCC24UByDTyfDtoSTuPwa2kvTB/rjLZBu5k66wG9ieAQqySUhr+dDhvrVxOPQ1toJ/jl0rQKQL2EIrxkkA==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY9P300MB1627.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:2e1::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 10:01:07 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 10:01:07 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Mon, 28 Dec 2026 18:00:29 +0800
Message-ID: <SY8P300MB0041A70A5BB1061455A75500B522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261228-bump-gstreamer-packages-v1-1-8d1f81935521@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY9P300MB1627:EE_
X-MS-Office365-Filtering-Correlation-Id: 30673a46-74f5-48d2-e676-08df64c97d7b
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|23021999003|24121999003|15080799012|5072599009|5062599005|22091999003|6090799003|261223233016899003|51005399006|41001999006|24021099003|260925184616899003|19110799012|25010399006|8060799015|26121999007|440099028|3412199025|26104999009|10035399007|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?TWE2VXQvVytyZ3BWaXRQa1hhbTlQcDAySVl5RXpaYnlqNVo3NTVjdUVGQnRW?=
 =?utf-8?B?RDd1REdzRktaM050cXQ4U25GSngvS28wVDdBQ01aUDhWN2M1UG5tSmY4eWxj?=
 =?utf-8?B?aHRLUDRNM3VwUlFIZzJncWlnaXREZHRGZlh3S3pIWUl1NUJJWWFZbnI0VG5x?=
 =?utf-8?B?K0xKYi9mRDE1UkpSU0VmYWY4TEhDaDA3dUpxRG5zcmVrNndEaEJnWm0yQ015?=
 =?utf-8?B?TElaQVY5Y2lva294WFFDYnZKcmZIdUYrODVjOTBKRThDVERxeVNxdGg0ZTdz?=
 =?utf-8?B?R0lQdWdGQVFsTEtGd2h5YXlYWjZIOUx2MUxaNEh1OHliT0YrUjJ3NXJLYkpw?=
 =?utf-8?B?OUZrL3Y2L0hRT25iaXZ5Q1k4dFhVTzVkYVo5NGdvaytHQkNWY2ZWdXJGS0w4?=
 =?utf-8?B?Vis5amlRNXJidHJwYVN3MzlpTlJqOUU4L2htMjQ1dFYyWnpOc09iMlM4Q0Nq?=
 =?utf-8?B?VjhmK25lRE5lMUI2S2VzTDJQelRlU21MSW1WVDlnNFNTMTJGTVd5RXVuRThK?=
 =?utf-8?B?T09GSjcydHRDOENHY1NraWVkamhZSU9jVlBjRHNhMVFmaW5KT0VPSGNCL0l6?=
 =?utf-8?B?Q0hNcElSdGZDV213eDRBVHF6Y3RNeE1CeHo1SWtOVmlzWmxlQWlDVDRMVCtG?=
 =?utf-8?B?ZURvUmJ5VHUzYS9FTmZ4Ykx6Uk5ONFpuWmdwTDRYa25pVXdyVE9FK1ZoeDRx?=
 =?utf-8?B?OG00ZGdYUW92dHlWOWN6MGpkQWpuUVNEdS91WkpPU21iTEV4R0paMnRUbzJ3?=
 =?utf-8?B?cWtOWUZNRVdmMmMwNkE3RlZ4bXRiTVZIQjJCWWY0M0xtM1JBT1QwMEVaYkND?=
 =?utf-8?B?SXFrck5rUGo2TGpMY29uTW5HTU5HSU5SaW1iTlBwOWU2V1pjSXRoTmpROHZN?=
 =?utf-8?B?bmpnQkhUdGk1UVRDR25Ga0JsZUhTVnVsYlQvQW0wTm1RTDRHMWRXbFowR3Uy?=
 =?utf-8?B?WkxJNlZpeTZzVmF0Tk1PNzdVRVBUY29haGV0bUpWbnovb2svZ3JBanJlYjJk?=
 =?utf-8?B?bUx6Yi9oL2Q1UDR5OFhQVmx6aE8xbDkycm1YZ0ljM0JWYStQMUcvSC90eDQ5?=
 =?utf-8?B?Vkt6MTVYZlpiN2w5czhMOUtoKzRlMHh4TmVObk44NEZyRE0vRFdLck9nOHNu?=
 =?utf-8?B?ZTJKZmY3d2owaWl6NkVaV05SUmQ2dkNiV2EvZE5WenI4bXZQTzFvNFhlbUxr?=
 =?utf-8?B?a3pwT0VnZ21CVy82aVVlMmhHTFZqUFhsUzkvOEphVlZ3STdsY05VenF6c25p?=
 =?utf-8?B?MGRDU1FyNUVVUmR6emdMYkZ3ZXIxa25ZcGNJWWxmNkhpU2lselNzVTY5a3Mv?=
 =?utf-8?B?UVNZc042bC9xdnVibUE1eUgxL1NGaDRwZmw0dUo5OUtLMUg4cmpwa0R0ekVY?=
 =?utf-8?B?ZndUM1Q3VjFrWkswVDBhNjJLZ1JxeTN0Z0p5MG9SVXYyMXdOZDEwL2ZGTkxN?=
 =?utf-8?B?Z2JIc1NXa0cvdHZYejhqaFVoSDNKVGhONk1OYkJMdmZyYTg0SmFFWno1a3dK?=
 =?utf-8?B?dWo0Qm0waVBrclJ1b256bE9pczJDUXpxWEJoRG9XK2EwNnk2MHY2WXozR2VM?=
 =?utf-8?B?cUpNUT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SUd3VG5VUGlZNEtyOWhjeDU4bkFTQ0RZbEY3NldidTlhT1Z1M1RPLzZNR3RZ?=
 =?utf-8?B?Q3BpVEIyZ2xZdkpFTDhaRzNRNEE5VjVlOWpOaENaY2ZqejVxSkRxNmoxUDRk?=
 =?utf-8?B?SjMxWnhhN2JDWk12WEwwYmVIeURrY3NqUlhrM0xiZlZlODFZakp4TXNyWktl?=
 =?utf-8?B?YXdUR3ZDV1YrbUdKZ2lSR08zWUx1S2swSEdnQTNCZnBlMlNDNG5XSFk3R2Vu?=
 =?utf-8?B?dnJVOVZ3RlBsNGIyYndWQ1I0eGxwTm5uemFGR0ZlRmVDeXRoMW50UGI3NmZi?=
 =?utf-8?B?M2RHRXFDWXVwZnZJdTN5TEsyNTRvbzZaQkU4VDlacStTTmhGY1hSZlU4V2Z5?=
 =?utf-8?B?SzRtVlhDb0Q1WXVSREFqaDk4SzljcmN5c002Um1CMC9UR2NXSkQrUlhlU05u?=
 =?utf-8?B?R0FIUTVKdG0wTG4yVmp6QnRWcTdpbVU0UUtBS0ovYTJ1V2JPTk84RkNtK3JW?=
 =?utf-8?B?NnlPM3RWQkhhZTQ5RytmZ3pHWXJBdlZabGN0eG1TSUkwdExZZGpGM0hrdlgr?=
 =?utf-8?B?d0h6SkVnT2hhVE9Cd0pDb1U3bVRHc1d6R1VvOWR6NXo4bEg1bXJGdUZkSm5B?=
 =?utf-8?B?aTFNN0lrV2xldklic2dJN1lOajNTNSswS1ZoZWhXMUFuQjRSQ1NOK1JkSWwz?=
 =?utf-8?B?cVZwdE1RQm5XWlRZLzdZME9Id0RCQVF5WkxxQ3l6VWlEeVpnaExmTkxUQ3hT?=
 =?utf-8?B?NitPcE8rWHJIdkpheXVkZjlKbkp0SGcxMnVjRVVZa2NteUhCM3Z1VTB2UHFY?=
 =?utf-8?B?MXVLenJjdTNOOTlSREVCc0xwR3VLMzg2eFh3RGNjcGtqK0Vnbno0Zkh4VEtt?=
 =?utf-8?B?bnR0azg2YlVXZVRzak50Y1FORjNlUGN0LzIzWTl3MGNaZXArckJla3hVb0RP?=
 =?utf-8?B?T0t6ekpOaUlGRDhXUHVSazlKbmsxc3BoN3NocVZ4eGI2Y3V6TG5jN2wyRzhx?=
 =?utf-8?B?d0hSbmVqanBaNUxHL09ySkM0UDhoTXJGTXVpS0ZzTTk4RjhKcG81ZmkreVF4?=
 =?utf-8?B?L2ZiVTZaRjNEMnpKbEM0WlJGNDdzdzJlYmdoaC9pMlh1S2MzV2gvdkZSbEgx?=
 =?utf-8?B?a1RIZm01T3RoQXlpdVJmMjNSQ3RiNGovUFYydVkycnJnekIxZ0RyL09WSXJF?=
 =?utf-8?B?VzRRQnczRDA4VkZoQTR6UUxXY0o3aVdQN2hmaFFHekNsTnhpOE1qYmtPNWk4?=
 =?utf-8?B?OHB0M212TExOemNVZEU2azlTRkprdnZ4anlxR0VBZC9iVHFidmsvcFlKcmZB?=
 =?utf-8?B?b2NRejZKUVRIQ2xRT3EzYzNOeWZyNW0waTYvQTg2Ritpc0RuUVRyc0h1OFkr?=
 =?utf-8?B?UHdnclZKdWp1STNPd00yQjhHaFZLeENDeHd5NVlsWXR3WndzM09ubmluTkV3?=
 =?utf-8?B?WThlMUxFVlVkeWV4MmJaWGgxLzR4cWNsKzduSERXYUc0bDFlelVRM2Y5QTZt?=
 =?utf-8?B?d29FUm1zSk16Zml3cTBPTTVjVTE3c3huQm5ldFNjS2xwZkp0WkZMSVRFamNn?=
 =?utf-8?B?clFIak1DWkxISWVmWVBLdkJxVysrRXc0MGd4SE5ybnpkNFNpcWgwZkdlYm5j?=
 =?utf-8?B?SlBRU1lRYThJRkNrU3FrS3psM1g0RWduOGsxUzRZcUcxK0ZxYTMvbFYrWEwz?=
 =?utf-8?B?Q1NhV0Nwa1BJUW8ycjR6U29HMFZzcWlMenJQT3ViSWRYdDZ6eGRBK2JPbUZ2?=
 =?utf-8?B?bzczazE0NDRQRlFZeVdEcUNLNFZTdW5Wd0xheDdaUTlPWFNubllJbkw4Vnp4?=
 =?utf-8?B?MHFINjVuYWM0UWJKUUxYcEpkZlg2V2RGdDNoQS81bC9wVkJqTlgxWE1KaWZM?=
 =?utf-8?Q?MGVHNH11SpvJutKJd7uT5el2D4TCTYiYfolWM=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30673a46-74f5-48d2-e676-08df64c97d7b
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:01:06.9599 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY9P300MB1627
Subject: [Buildroot] [PATCH 1/2] package/gstreamer1/gst1-interpipe: change
 download method to wget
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since we have switched this package to Meson build in 53d2cbba16d6
("package/gst1-interpipe: change to meson build"), the common/
submodule, which is only used by autotools, is no longer needed.

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 package/gstreamer1/gst1-interpipe/gst1-interpipe.hash | 2 +-
 package/gstreamer1/gst1-interpipe/gst1-interpipe.mk   | 7 ++-----
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/package/gstreamer1/gst1-interpipe/gst1-interpipe.hash b/package/gstreamer1/gst1-interpipe/gst1-interpipe.hash
index 7004466e60..6e9f48afd5 100644
--- a/package/gstreamer1/gst1-interpipe/gst1-interpipe.hash
+++ b/package/gstreamer1/gst1-interpipe/gst1-interpipe.hash
@@ -1,5 +1,5 @@
 # locally computed hash
-sha256  c8614f53c65aea9086cfa64803ceb0617e5ef699413a1effbb68aaea23ca0c1c  gst1-interpipe-v1.1.8-git4.tar.gz
+sha256  981c40d4da47d380221d0435393416b42bd762584c905597de5fe5c373ee46ef  gst1-interpipe-1.1.8.tar.gz
 
 # Hashes for license files:
 sha256  16d7caa6cabbfd0ca47e064a7b48cb446d013e84ca88c854d6470851752136d5  COPYING
diff --git a/package/gstreamer1/gst1-interpipe/gst1-interpipe.mk b/package/gstreamer1/gst1-interpipe/gst1-interpipe.mk
index cec23e7fa7..66af0e154d 100644
--- a/package/gstreamer1/gst1-interpipe/gst1-interpipe.mk
+++ b/package/gstreamer1/gst1-interpipe/gst1-interpipe.mk
@@ -4,11 +4,8 @@
 #
 ################################################################################
 
-GST1_INTERPIPE_VERSION = v1.1.8
-GST1_INTERPIPE_SITE = https://github.com/RidgeRun/gst-interpipe
-GST1_INTERPIPE_SITE_METHOD = git
-# fetch gst-interpipe/common sub module
-GST1_INTERPIPE_GIT_SUBMODULES = YES
+GST1_INTERPIPE_VERSION = 1.1.8
+GST1_INTERPIPE_SITE = $(call github,RidgeRun,gst-interpipe,v$(GST1_INTERPIPE_VERSION))
 
 GST1_INTERPIPE_LICENSE = LGPL-2.1
 GST1_INTERPIPE_LICENSE_FILES = COPYING

-- 
2.98.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
