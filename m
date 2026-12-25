Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C62606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 08:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RHiT90Lg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=FJ4Ptmgt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2123540AA9;
	Fri, 25 Dec 2026 08:16:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ElUODNZ32AX; Fri, 25 Dec 2026 08:16:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3419640A93
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798186617;
	b=lPH/QLnHBc7EXuGCdq82NFeg3iZ1v45d6npP4pCsV9TdZD1PtVaeAAwDvjMDVsGw++Ow
	 4rIDR1N1MAlx1O9YtCXk1ueDjaKl7eDAbjO/NxdItoQhF/uLKIrZM+JrAcXYDdEAz1Clh
	 ve4I6O3xRn+z/03kvwj36Mik+BhvNhGpW1cTv8TFN3llo0A2VuY56DIqcGKI1HPnkUv1X
	 QIZgVwDTDHAh84U9HY/9qGxU/xGuojVAzZsekvKLoe0UYA2aKY1P6knv7Dpx67T5QyBn8
	 L3msPIvJG6PDZA0aTTPIHZoR5iIb5KB5SIikWz6xO3hfzbqkK/aqrRGwUh8cvTcb74w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798186617;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+pmcE1LznQcF3hLJq1CPJEY/grPJnnuu499H6CELNJw=;
	b=nrZclvHgAhrZXR6iu4FW+DfWjZW62NwXG5FelSi1AU5v07hNwtHloUAKQ5RtsEIxEFw0
	 XM7GWEX81kP4VjVwcyJkH04745QofkHRkWnMM95kNQ4Z3n1b8YmYeiJdpLiOVVVTqRENT
	 rMGxhCMMFBh0gZ9imAtTybByJyQ28GtL5ak7DpwjAQoM6e5u0eTh4fhW1QWmCKL5LCl5d
	 7a2Xuax8TiocjM3G/bgqKO3y2mopnHAe9QHXEkb93mCBvZSJG/nUSXAy3pSrRhQo3lslI
	 UJ7JS4zCDK+LkfLRjGaKNRLpGM+c1KyHEeDKsFNgfNrUwNLydX6d9p0lhcg0AHDfkvA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798186617;
	bh=+pmcE1LznQcF3hLJq1CPJEY/grPJnnuu499H6CELNJw=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RHiT90LgnDDDth0LULilzfJyeR7EL/kVkL1+gAR7k6fsb6xtTtsG3Swg+kmbaY1aC
	 h9X/oIZCViEpwhXUF6JGykoP7GZOo2HzHPjPSxyckdMb0ifMgiRKZXnEnYqFxXWpOD
	 UgWhaeA2fSLmTxf9p5Z0LKw/TAljvYBTzWjtPXvBm/L0C0koSLEsC5bL5PNwuPjkds
	 vCVt8/SF4pO8tIvD1YiYuf7dOEwWP5sq/ZmCFYej+bZLsYF+S5n1IWBOnJ4JNSlIB3
	 3Xvi8bsi1DF4pSvSfdT/evETiiCvI8TfkQ8mnzvboX8QHjYx0IlYHI1ZDojqKG3y4S
	 igMGi2wWjTwuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3419640A93;
	Fri, 25 Dec 2026 08:16:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1001D1A6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 08:16:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E8E6F6064C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 08:16:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0qpiOCLWibpf for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 08:16:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B5987605DF
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FJ4Ptmgt
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com
 [IPv6:2a00:1450:4864:20::62c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B5987605DF
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 08:16:54 +0000 (UTC)
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c5690bc00e9so567829066b.3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798186612; x=1798791412; darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HN+h/vk0OyoF8R3T8wMaj4oZswMTzjPEb3MkLj2jh4k=;
 b=FJ4PtmgtgPubRSjP/k9GpljPtheq/oUa1lLZiDozaTFEIv+LUedNOE+JI48CJy9WFN
 JOjFdzJTnbvV1ZCrDMcmVJNXANqvfC/PouM6yQUD1mHUCPado/33r+ln9641Klc8Z6/M
 CWiwQvkugygaFVDtCBNKayQBbvkeHb0ek2AXmlkY4KO0+H776k7zh6V7JI0rnotLoF5j
 Q9BsTAbFAIJ/Lbex4m1Nee1Qq4TWEqQkhr8aQM8Y4C2L+TT1AWtCsGoPzDJtrjucGs1x
 6z5Uw41rQ1hpdZk4aKXt3BS1ieO5XsYYIaylcVMM6f9IrkdpDI4ooNT+heKfE+QRMjD9
 LPsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798186612; x=1798791412;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HN+h/vk0OyoF8R3T8wMaj4oZswMTzjPEb3MkLj2jh4k=;
 b=JebfwwqLmAfuMNdKyF5hfBm32pi1AJifarnAP8IbWEjCrUCnrUnOYty9wFJikkWUVj
 zxQFvh+bWDmGShQajQqo7knDtRvB3uaf1ES5XSv0L2viTAdW/DPWnUc8A5C97Pa9KHyn
 T+zVhTSNZuv6XRnKpX2C9xV2nbQqwdmIISGzj57nEOisvGevK+4Q1FdzlMCPeeA+LqfB
 gRoBQaB4d53p8uPZUycOsl754q4ZHsfXJ8gcbFnIaX5mp01FpbkoKquC/m2sA3n5Ldg+
 07Qawe6TYzxWxNTUXOlrjPzWe22lmj4JJRvsSZSwqwRWPBIWg4OjgByBppT4+OtQbtzh
 7ZRw==
X-Gm-Message-State: AB4q+uGHBw/WwwvZ0GCTO3ltKK0ZzdURUQbxO8NHPUlmvhq240iosRZi
 ZmMwlGw/7ax1WwEDrOw5F3feyF4pU9reAYY5Y8fICCzNiJXRZ0AVngGV76wCvaxjsuUhVllUoIx
 2x/tya4N+mHE0RXG2hnyXYpue2oGDZz/X0El+
X-Gm-Gg: AZFdTZcy7BgGzb9G/0qsEfNEOuKIzWUs403VqaiYbJBY7RwAI3xZ9UyUW4c0CK+XjHX
 0L5cfosDrdoiXfOVTCZu+UzD2gGHlqnKEKypj8rEEVLE4W/xQPZIUiDR/BmwBFfeti2/lVyCQ8p
 dsbZu/Xm2qpErc2dX/Wvfst1H0G3c7h6CLfQvZbRHwN38HKHGUW0HD9vTzk48tU8x8JozNeQDPb
 1nyDB5n1R1x6AAZaQmgm/NrOZMEgcaRnEJkrhgtOkWfofGHII0tz6Rj2ha8Kym5jyhmXqnh5Ibl
 KAxDoGcUGTZgnUqOvy+gP9jOpo25TVmINM6q39qmYmjbje5iUBIVoY7nSyvFEVaG9Qo5PeVefEX
 efUnayTouHQhJ4rsufsS0IjRnMBTFE4mTt9NHlpelQlCw55zNf8LVINzx5cA=
X-Received: by 2002:a17:907:1611:b0:c52:bdbc:5860 with SMTP id
 a640c23a62f3a-c59ea7c03ecmr728283566b.12.1798186612290; Fri, 25 Dec 2026
 00:16:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225005657.58476-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005657.58476-1-pepe.schlehofer@gmail.com>
From: Yegor Yefremov <yegorslists@googlemail.com>
Date: Fri, 25 Dec 2026 09:17:45 +0100
X-Gm-Features: Aa3M54rZhrRjYFGnfvMtaqTpKnmvgu8oLdrs8rw6Yc74wNmlRVSejVzU6KKoQUM
Message-ID: <CAGm1_ksaG9gxaE23ntsSoLRtQQV1fSRxW6qpvm8_q7Wf=rsPEg@mail.gmail.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH] package/ustream-ssl: security bump version
 to git 52fb242b17
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMjUsIDIwMjYgYXQgMTo1N+KAr0FNIEpvc2VmIFNjaGxlaG9mZXIKPHBlcGUu
c2NobGVob2ZlckBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gRml4ZXMgdGhlIGZvbGxvd2luZyBzZWN1
cml0eSBpc3N1ZToKPgo+IGh0dHBzOi8vZ2l0aHViLmNvbS9vcGVud3J0L29wZW53cnQvc2VjdXJp
dHkvYWR2aXNvcmllcy9HSFNBLXcyam0tcHZjZi01Z3dwCj4KPiBJZiBhIGNsaWVudCByZWplY3Rl
ZCBhIHNlcnZlciBiZWNhdXNlIG9mIGEgd3JvbmcgbmFtZSBpbiBpdHMgY2VydGlmaWNhdGUsCj4g
dGhlIGRhdGEgcXVldWVkIGJlZm9yZSB0aGUgaGFuZHNoYWtlIHdhcyBzdGlsbCBzZW50IHRvIHRo
YXQgc2VydmVyLgo+Cj4gSW4gQnVpbGRyb290IG9ubHkgdWh0dHBkIHVzZXMgdXN0cmVhbS1zc2wu
IEl0IGlzIGEgc2VydmVyLCBzbyB0aGlzIGRvZXMKPiBub3QgYWZmZWN0IGl0Lgo+Cj4gU2lnbmVk
LW9mZi1ieTogSm9zZWYgU2NobGVob2ZlciA8cGVwZS5zY2hsZWhvZmVyQGdtYWlsLmNvbT4KClJl
dmlld2VkLWJ5OiBZZWdvciBZZWZyZW1vdiA8eWVnb3JzbGlzdHNAZ29vZ2xlbWFpbC5jb20+Cgo+
IC0tLQo+IFRlc3RlZCB3aXRoIHV0aWxzL3Rlc3QtcGtnIG9uIHR3byB0b29sY2hhaW5zLiB1aHR0
cGQgd29ya3Mgb3ZlciBIVFRQUwo+IHdpdGggYm90aCBPcGVuU1NMIGFuZCBtYmVkVExTLiBBIHNt
YWxsIGNsaWVudCB0aGF0IHJlamVjdHMgYSB3cm9uZyBuYW1lCj4gaW4gdGhlIGNlcnRpZmljYXRl
IHN0aWxsIHNlbnQgaXRzIHJlcXVlc3Qgd2l0aCB0aGUgb2xkIHZlcnNpb24sIHdpdGggdGhlCj4g
bmV3IG9uZSBpdCBzZW5kcyBub3RoaW5nLgo+Cj4gVGhlIG90aGVyIGNvbW1pdCBpbiB0aGlzIGJ1
bXAgZml4ZXMgdGhlIGJ1aWxkIHdpdGggT3BlblNTTCA0LjEuCj4KPiAgcGFja2FnZS91c3RyZWFt
LXNzbC91c3RyZWFtLXNzbC5oYXNoIHwgMiArLQo+ICBwYWNrYWdlL3VzdHJlYW0tc3NsL3VzdHJl
YW0tc3NsLm1rICAgfCAyICstCj4gIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAy
IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL3BhY2thZ2UvdXN0cmVhbS1zc2wvdXN0cmVh
bS1zc2wuaGFzaCBiL3BhY2thZ2UvdXN0cmVhbS1zc2wvdXN0cmVhbS1zc2wuaGFzaAo+IGluZGV4
IDlkNGY5YjAzMmYuLjdiYzkzM2E1YWIgMTAwNjQ0Cj4gLS0tIGEvcGFja2FnZS91c3RyZWFtLXNz
bC91c3RyZWFtLXNzbC5oYXNoCj4gKysrIGIvcGFja2FnZS91c3RyZWFtLXNzbC91c3RyZWFtLXNz
bC5oYXNoCj4gQEAgLTEsMyArMSwzIEBACj4gICMgTG9jYWxseSBjb21wdXRlZAo+IC1zaGEyNTYg
IDczZDQzYzhkM2FlOGFjMzg1NDg3YTU1MDkyMDU3Nzc3NTBlNTljNGM0MjY4NmFiYmY5YTg0NGQ4
NmExYWQ3OGQgIHVzdHJlYW0tc3NsLWI3MzI1MDgwODEwMTk1NTQ4NGFjNzdmNTQyOTA5NTAzYTMx
MDQzY2MtZ2l0NC50YXIuZ3oKPiArc2hhMjU2ICA2YWI2YWIwMWNiYjMwNGE5Njc3OWYwYjI1MDMw
OTY5ODA5NGY2ZTljYTE5MWZiODZmYTI2ODVmMWEwN2ZmNDdiICB1c3RyZWFtLXNzbC01MmZiMjQy
YjE3ZTBhYTc5NzgzM2JmNTlhNjNmNDk2YzFhZDI2NmJiLWdpdDQudGFyLmd6Cj4gIHNoYTI1NiAg
YjI1ZDE4ZmQ1N2NhMjIxOGI4ZDQ4NjU0NmY3MzdmNWVjOGRmOGI0YzYwNDc1OTA0ZmM3OWFjNDQz
YjQ4NzkxYiAgdXN0cmVhbS1zc2wuaAo+IGRpZmYgLS1naXQgYS9wYWNrYWdlL3VzdHJlYW0tc3Ns
L3VzdHJlYW0tc3NsLm1rIGIvcGFja2FnZS91c3RyZWFtLXNzbC91c3RyZWFtLXNzbC5tawo+IGlu
ZGV4IDZjMjQwOGJmYzUuLjRiYWNjMjRiOGYgMTAwNjQ0Cj4gLS0tIGEvcGFja2FnZS91c3RyZWFt
LXNzbC91c3RyZWFtLXNzbC5tawo+ICsrKyBiL3BhY2thZ2UvdXN0cmVhbS1zc2wvdXN0cmVhbS1z
c2wubWsKPiBAQCAtNCw3ICs0LDcgQEAKPiAgIwo+ICAjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIwo+
Cj4gLVVTVFJFQU1fU1NMX1ZFUlNJT04gPSBiNzMyNTA4MDgxMDE5NTU0ODRhYzc3ZjU0MjkwOTUw
M2EzMTA0M2NjCj4gK1VTVFJFQU1fU1NMX1ZFUlNJT04gPSA1MmZiMjQyYjE3ZTBhYTc5NzgzM2Jm
NTlhNjNmNDk2YzFhZDI2NmJiCj4gIFVTVFJFQU1fU1NMX1NJVEUgPSBodHRwczovL2dpdC5vcGVu
d3J0Lm9yZy9wcm9qZWN0L3VzdHJlYW0tc3NsLmdpdAo+ICBVU1RSRUFNX1NTTF9TSVRFX01FVEhP
RCA9IGdpdAo+ICBVU1RSRUFNX1NTTF9MSUNFTlNFID0gSVNDCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRy
b290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlz
dGluZm8vYnVpbGRyb290Cg==
