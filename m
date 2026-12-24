Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E95606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BsJX7NlA;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=R3pw8uYV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6FB3C80DEA;
	Thu, 24 Dec 2026 17:15:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z8jWdca7j8CD; Thu, 24 Dec 2026 17:15:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 856FE80E86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798132531;
	b=Tk/nwfVPgkmKnDuaoFZTyNCn5CyEYoBWevuAxijt2KWEpNJFpfb3tj7u2eWfQkIJF3g5
	 joSe/aFp2qkkDNGeYXGDFN3C0XCdpfj+2Lu0Ce3NbLa8AR0eEPzVluNUXpaiw4EVGBhc5
	 oQ80QE1kS4YJ1RAxgPpyzm0xor+k0VoWBmBdXuQaFljMnchQLORlgJ43V+OqLfjPrg/nE
	 qsTQZicLQ5EkxhGkaaMezrushFGOPoTXIbffOJmtnoCLCLXlydDMfIpRTtH2MW/h+mSzq
	 ufpbhg1ZTbd8uAxV5++qpuT1pjqxVg3y1l5eWRQbw1jII1zgsumJSKI+cxWT0zB4Nnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132531;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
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
	bh=KSo7tFllQ0pOK4FA3A11CZLJO6MPiQ6CpMpj49pianA=;
	b=fEpXXytSeBXD0yyGg4zMgz6i8VC5aIX2w/G9koMUCxScFYU4Q8Akvb4/aTtkaiQW+Hpv
	 5quCh+alwgEdW6gFOftly2F6TQYoydsNvuq4No1A7lvSP6Qgu/JBWfjqT/YES2taMxn4q
	 tR3F5egbQfiUJhcrwnM4dyvGiEpcXohXY3MOwAFAhv8YmQbXK+9X/VxN4ZzbKO6G3zvDF
	 U0ebzg+eXTOY7W8cMhucqRSt0QWijpeUTMJUMYk9TuddtkVWbr9737FwFUZojbl0/Wfd3
	 2cxCxX1ziAvQ3ZoOQFbrjXxOQEMKYaLTeaTRFC2aMdxreoMzOa8zWCU2hS4X7gk1KhQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=R3pw8uYV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798132531;
	bh=KSo7tFllQ0pOK4FA3A11CZLJO6MPiQ6CpMpj49pianA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BsJX7NlAlmyUJ++ccnfOUs7N7QQVrHQyyAO16DrdnzlapQPk1wZc+rkd+FW5zmuwH
	 LkL9ilGrhZcq71BiCpW6yuxnjJhB/i8VItL8eXQzzQAMiDcTCJkMp9kO9K6+gYJ1iP
	 oasQm5+ldROC0ZwElHfnb4l60Nz45cFYWpPNxvWvM4z30JVlV+mZhFtCgBM3xbtr0c
	 Li8NPj/9Vr3TUwk60vg1g+thThVc3a4dF1HCzRVzkyHj54yitRhcuafO1XWfvhF+uy
	 9JJ5YvRVX0vHFFiYnrq/ECkuFPmo0rwfeRdfsRePjEUc60r1uXJi54pdkLOS2chfcK
	 fFkBGo+vV3ToQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 856FE80E86;
	Thu, 24 Dec 2026 17:15:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CDC7775
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B00CA80DFF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jw8fhmEJ9wSn for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:15:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0225280DDD
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=R3pw8uYV
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0225280DDD
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kBRTeKgmXjBG/bCPyTpuhxLowikggBEXWn532MI+78k=;
 b=R3pw8uYV/4PiSxgpoyft3Kic8QpsUKGDv/VVJSNGmle4UOEkzzpyVtE5tKLOjSvP0ofjjpbM5DWzH6zVjC9MijyObc7mGubRrVbpMN3Q0s9TbrNrK4Sq3qWENpENAVy1DpLwaJC44fw7UvlATD9JYjpfxNTW6I9EmAr2RUMCxMuTpK1NSn/sXou4xWIb7DiXKQIej0eeKSO/kar3B3cX2cmy1Ye3mWamVFvRa6OGxBBcvAZrxJwXk/WOEvQXzEMXDnUkxq/VkSYqXsbQVad7YbE/BEvAXDxMrVWTcZuVlc7yZuAHqLwqN6rTBIOezNB/rw4JX9C1iic198gs1xokxg==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0679.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:292::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Thu, 24 Dec 2026 17:15:19 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 17:15:19 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Fri, 25 Dec 2026 01:12:03 +0800
Message-ID: <SY8P300MB00416BCFD81F5093767FA429B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261225-gstreamer-1-28-10-v1-6-cce02d1837f7@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0679:EE_
X-MS-Office365-Filtering-Correlation-Id: 6de9bae4-50c4-4409-953b-08df61e17c7e
X-MS-Exchange-SLBlob-MailProps: obhAqMD0nT+6TxoHw5fNkboUl/ASnSn24wxIBBUJuJEFJ0DNnCz+eFmiuuhxYXe0s1OqmCO5MAFwgeOqf7sQrDBsr81pfbs20IF/qA5tdQDCQqMUVyk9KM4fcEFxWKy4yf85ku4S5iRE0xCLG4X7MfLyMc/0E0wYQtlj9Sv9EvaInPaaw8vlZfKCp4ZBOmRDRuHCG/R6m7CJMCEkFnH+3CP+iZ15ZvZ4SX4x9ngBSyq43Bil7w+5cY/lNc/l1NCf6bOV3BvK/E837il/qZvXnTIeM4/52MeAqoaa2Ahh6NNsA+mndKEJoVB34xB1PmTDqdAr0aPAuVPhWyjaH9UWzDrqNrezsFJPQuTnZYPvPOpsJoZ50+XeOVSx2MQKVdPtbj9q3wJK5fSQP5oHuav1CAe6wJSuEBOvcdr+ve1LYchpkf8Mwdsj7q0gZFr6IwTE9h8il6GOLp78tAw2XU1D9Pm5IBZa2mSVDVmiei9iwCPHJNQpqIZyUbFf1yXn7vJuEpcqyO7tOaPEQOV6ToZXKflPsRgYRp5B2BivIUv0o4JLmbjYdBHtiJZHRPP+kjnMbQQErshNqKAo6sDOEzk4KbS+5CYUWAH15MBFCx/v99go8qyv93u/P/RTtJGo75juyAhbzmZvf9VJrv8siOjVpqo/oYAobqyzWMlcV8DRNTaBZiqEyLkJncaEC2djR6jV6XvWCmpDry1ppOEM5XAwjz3Hsg1TEEOdV4+6iCai7KWjc7tQUSZtuUjNhYtyIHfwK4xENGFHgRjSHW7b18KLXQxJhGd7kbbbsYNJjRRnaNupykv/c29Xh4EJdjtzkDWn
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|51005399006|19110799012|8060799015|25010399006|260925184616899003|41001999006|23021999003|5072599009|22091999003|24121999003|24021099003|15080799012|261223233016899003|6090799003|1602099012|40105399003|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?MXFDRFd5YTNyM0hOeEJ5VG81aXg1WDNkMzd1ejduSVJlSmkyN0xMMjBvQU0r?=
 =?utf-8?B?NjhGZy8wemRGM24rRUxTaW1iUHNpOTJOYURZZnpmK2lNb2tpZGJ4M1ZtcDdu?=
 =?utf-8?B?ZGhIakt2NEg1eHQ2azhBZFdZcjNRNTBIdGNhSHpZOWY2L1h3VEVZS1huZEs4?=
 =?utf-8?B?dWhjYVpwdTcrSkRXUlZLWVR4UVR5WXNKYWUxWlRmVGpqR2NXa3hQYkgxTWpy?=
 =?utf-8?B?Y1hTcjkzdUdXU0c1SCt1M3VWOEs3V1g1VmY4dm9HUHVqQzI4dWE1QTB0N1J1?=
 =?utf-8?B?bHJCMis0WGZ6SlZBYmltc0hESENMMU51bVAva2F6ZnlGMUxabmVrNTZRT3pl?=
 =?utf-8?B?N1MwQ0FNQkFYNldpbm1nV2t3WGg4MnlJdWdnanczUTY0TU5XTkxmVEI4a1g2?=
 =?utf-8?B?SHVnRVJqK1BUeWlXM1BtcUVkNU5iald2U2pZc01JT005c0taRHBDK3FFNHU3?=
 =?utf-8?B?Z29lcUZmN3djMHllOXo0U0wxdmRFM2w5S3JMZ1VyUWxRdDNmOCtpQTdLTzVH?=
 =?utf-8?B?TmdkOXVJWnlaTFFoa3FSaGZMcXhNRXlzdU1JUWVhMTZVbzNXSnRBd1MxeWY3?=
 =?utf-8?B?aDE4WGNjVDRkR2NwdXJCNC9tZmF5WUt2NjZGOGdXWU43dGVEQ3YwUW5EZ2dN?=
 =?utf-8?B?a2pMakQ1cGgyRlhFVE9vdHNMSEhJaDZmSmRQSHRBaVhnSUZWdHNCNU9rTWVN?=
 =?utf-8?B?NzVtbkNzUjd1V1FBcE1nT0ZqdCsrNU5EN1NzSzYyaUovRTFpeXl4SzNmZGZa?=
 =?utf-8?B?dVUrSWh6dEpWZ29sRjBOK1FTeWVVVllnN2ZWak1RRVdSN2VHYkhmUkZNWGp6?=
 =?utf-8?B?ZTFLd2poUDN6S3JmMCtHdnVVOHdvcTcydlBxSGVQQVhTcndvSVQ0WEdZdUhL?=
 =?utf-8?B?Ryt2d1N2eWZSdlBIQThXRE14WUFpZkFXa0dGSWtFVnRNUFZZOUZmNWd2YlJm?=
 =?utf-8?B?ekozQ2hLZ2E4SS9JdmtMQk5XbUNQZE5ETTN1Q085SFpDZkczbDd0YncvWEUy?=
 =?utf-8?B?UGJhWGpKMk8reEFkWkpEak9Ra2h5cExsVHo2dTZ5aHVzSm9VdXFLazF3cVBs?=
 =?utf-8?B?RUMwZllwMWp0ZWg0RFVPb1JqaHZwYmFDdC96cm1sd3BKZ3Z5OUp2Si9ESXdp?=
 =?utf-8?B?TlduSUY2ODJJRmk4dDVCckEzMWxvbmo4UjFjcEZtN0ZlMDlzN3VROXJGSFBX?=
 =?utf-8?B?RkcvdmFieUkzSEttWCs0byt2Wm9pN0YzZVI4c09sVEV3VExtUWtPOGhaR21v?=
 =?utf-8?B?UjVIbGxUdnh3MGw3aGU3dmQ0VXovakY4T29Od2VFSm9JNHA4RnlPd2dhc2Zt?=
 =?utf-8?B?UURrYmIwZkFGSC9QYjVtTDF2emNVVW5qeHZUUFNha3FjVFo0T0lramxLV21W?=
 =?utf-8?B?Z3U4aDh2Mm9zL2NEQnAxUE40dWJTRFk1SHNtS1FXRzFwbGVSMmtsUWNCczhZ?=
 =?utf-8?B?UzJTY21yQlBNRkpjMXR4cFJhMTdKOTVBWGFsNFNWNmtjTVpxWVM2MlVDMEYw?=
 =?utf-8?B?L3hoSk05djdVT04zMXJ6Z0NXMFdiRnlNMXZyUzYzWHZGK2VGOGhUVG9hMG5S?=
 =?utf-8?Q?WfyVApLPJyUADi1vDwnW4Eng4=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QnFhOHl2MzluSUJMenRCcUZsY0tWd25ldVhGRDV2alQvMnhWWUkzanpwdVlR?=
 =?utf-8?B?RE8zeExnbTdyRXE0ejRETW1Id2p3aGoxVlNUV01Wdm5DZHJldElFS1JISklW?=
 =?utf-8?B?RmNTeWZoem4zTVJYV1BhZEMvTjdEZFkxd3J1SFh2V3dFMC84eHREK1RQTTVr?=
 =?utf-8?B?cng5UjB4Um8xemNmZ3RuZVNEMXJaMWtxcC81UVYxbmxoODJ2NEV1eWZlRVps?=
 =?utf-8?B?NVFXTFV2bk9IdU5VbWRlZlJ1bjJ2bTlwNVhKbXdNVklxb3FtL2dFM1EzcGZT?=
 =?utf-8?B?VHlBMC9mWUgwdFlVOUhLb3hGWnNLdy81TWphMjBXRkJEc3h2ajBvQmJ6cFgx?=
 =?utf-8?B?c3FqWEJkRmdYbDNWaVBGdC9KaGFoc3RXZlZvMElrWHJYMk12c1hyNGhJdHkw?=
 =?utf-8?B?NVhUcGtWMXdwdGhwYVZWaERuZ2hvSG8wZGVYTWdsQUZZOTduY3VXWFZibXZs?=
 =?utf-8?B?VmZ2WE9ZcE5lNWUvMUpDT21rYy9uaFdTd2kwdFd4c3ZkS2hwSzAzS0RXbVpY?=
 =?utf-8?B?cUc3dXk1V3pkVlNGWlRjWFlIMXhJRG9kOXE1eFhtdDBCZFRQMnBxQjViV0Iy?=
 =?utf-8?B?TGJiaE9IelZZUDUwQmdRN1U5Wm5sRHVTaWJTUjNMdjJNQXhHQTdYbk1GQXh1?=
 =?utf-8?B?OGorOHlTTWdhNVhycHlvOTZ4NHJZSHIrQWlSMlIrRlptclg2WDhpRXkzeUdM?=
 =?utf-8?B?SFlxamwxeVVxcmFEVkZTZ01YUmNGdzZ4SVcyK2RlbWZSeEIzWDNSdlc2RHVS?=
 =?utf-8?B?Z0tmQTV2MmRTNm8rVmV1cXB4VzBkUk5mbURmQll0M21xazBOaHFGK1JoaWo4?=
 =?utf-8?B?eldMeDFCUjJXMVBoZHdFOW9LSG9hZWVXeklXMGtkSSs4K1VIR0JTeXQ0dHFW?=
 =?utf-8?B?bkhBS3BrN2FRekt3b0YxYXFJb2FCc2xaZkVVUHR6RUI3NWhWMWRURzJNamJk?=
 =?utf-8?B?UDhTS3BRRnBjN0hiMEdCYlE5bkdaUm5ISjFPbjFhb3FtazB5dXdsNzFQcnBp?=
 =?utf-8?B?a1BUV0E0eGNXWlpReGFLZ3pDRnl4ZE1FL2FnNFVEdG5STGFPdHBkaEIrenEv?=
 =?utf-8?B?WS9ET0pPYkxSREhFd2YxbUd1dVQ5V1Y1ano2aFBuaEZydWpXa2NIdW9UdHFr?=
 =?utf-8?B?L25KOFUrVjlDaE5xU1FRR0YySTN6Qlh4d0drSkVGdkdSVDdZQUl1dVdreXBr?=
 =?utf-8?B?YkQ1RzBBUmRVRFdoSnpiUTFXdFFlQWZyRFNkblBvQkx0QXhISzVnM0NOUXBh?=
 =?utf-8?B?TmhUV2w4NHc0QzUwdmZCY0pubFhtT2kxK2dOcG02K3NRN1lYTFFKQWJqYldr?=
 =?utf-8?B?aUpPTVZtTEtmWU5OZXdlNmFtdHFWSmdhdG9XZUx0WjZiWHdqLzNFRGlUM05u?=
 =?utf-8?B?VDF6RWp5YjROS05NUzh0WjA2Vkw3TCtiRk1seDFpUFN6MURUb0pEazkzUDZr?=
 =?utf-8?B?K3dVRUZ1YjZlVWdsdmd1VHYzYmJ4QzczWC9vYXYrMzBGb1VuV1U3K3FwRW1H?=
 =?utf-8?B?RERURXhkbWNCRHlNK1FWZGd1UVdjYlk1ZitZOVVkS3lieWNBdXV2amk5TkF4?=
 =?utf-8?B?YUJkSFAyS2VvOVgrcmpuVExSSjdUd2FyZ0xJVzJ3MWhjc1lobFYyMEhDaXM5?=
 =?utf-8?B?Tkg3SlVESmJWNERta3lhUmV2UnpEYmtPbEgyWmxHNytPWlhUQ2JyMkExU0M3?=
 =?utf-8?B?b2VuNjBJRE05WndkWERqdjVmajJNSUxVeHJNZ0xWMXRMWjBlN3N6U2ZMSHBp?=
 =?utf-8?B?dTB2MHJuQ2sxdkNnZi9xVU8vWm5UZWIrS2U1MTd1TXdCVzZpZjdzazdsZnlm?=
 =?utf-8?B?cUlPangwQ0hJNkQrbFBpckpGdXV5QUlsZGp1VDZJanU5bElvUUl1cFZTaUpC?=
 =?utf-8?Q?YwDmApNwktjpW?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6de9bae4-50c4-4409-953b-08df61e17c7e
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:15:19.6304 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0679
Subject: [Buildroot] [PATCH 06/10] package/gstreamer1/gst1-libav: bump to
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For more details, see the release notes:
https://gstreamer.freedesktop.org/releases/1.28/index.html#1.28.10

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 package/gstreamer1/gst1-libav/gst1-libav.hash | 4 ++--
 package/gstreamer1/gst1-libav/gst1-libav.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/gstreamer1/gst1-libav/gst1-libav.hash b/package/gstreamer1/gst1-libav/gst1-libav.hash
index 112feedeba..829519a76d 100644
--- a/package/gstreamer1/gst1-libav/gst1-libav.hash
+++ b/package/gstreamer1/gst1-libav/gst1-libav.hash
@@ -1,3 +1,3 @@
-# From https://gstreamer.freedesktop.org/src/gst-libav/gst-libav-1.28.9.tar.xz.sha256sum
-sha256  4b3df21fa70972a80891d2298cf32c14a62c3db4483d545c7ac018230399186b  gst-libav-1.28.9.tar.xz
+# From https://gstreamer.freedesktop.org/src/gst-libav/gst-libav-1.28.10.tar.xz.sha256sum
+sha256  0a1988dff6fee52a238544187c58a843091d054b2c93bcb559cb505153930153  gst-libav-1.28.10.tar.xz
 sha256  ad2eec519ebd4b5df86ea84dff24ae3bfa2edea846a703b58902dd221ae375db  COPYING
diff --git a/package/gstreamer1/gst1-libav/gst1-libav.mk b/package/gstreamer1/gst1-libav/gst1-libav.mk
index 548b78a2a8..f0b3226382 100644
--- a/package/gstreamer1/gst1-libav/gst1-libav.mk
+++ b/package/gstreamer1/gst1-libav/gst1-libav.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GST1_LIBAV_VERSION = 1.28.9
+GST1_LIBAV_VERSION = 1.28.10
 GST1_LIBAV_SOURCE = gst-libav-$(GST1_LIBAV_VERSION).tar.xz
 GST1_LIBAV_SITE = https://gstreamer.freedesktop.org/src/gst-libav
 GST1_LIBAV_LICENSE = LGPL-2.1+

-- 
2.56.1
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
