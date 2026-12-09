Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC47606A32F
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 12:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bPQc/qTA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 05F17404F4;
	Wed,  9 Dec 2026 12:31:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Dp5bW38jHlC; Wed,  9 Dec 2026 12:31:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EE31B404E8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796819468;
	b=UV9Y9cMH2O/1KJqxnmDTtV+UVji8GKh/7ci5hGfxeagnvE9KYtW9s3Aq1kKpM3WfYdtF
	 /3g5n7GpfLh2r/f4+sXyWIFR596h5BOYFZ4u5SXbbK0qw3N7WfVbnY9GKgUzN0p6v4sU9
	 UAG7R2qzpO3hRFzJqcL1uNnul0w7RBHGTuMrUMSyQyBCbUEcoFi0h1CBo0c311fdZMh/e
	 5x9RUYz2oqN+JUUO3znn9yEWXbSKicyGzu6CSa2g0aEzf1v7my2OV6SxPRuure513mBIE
	 8WMdUrf7ysS8VfSVpd4e9KtbmPt429nOIJeMMYZarciQhhkstNRYZkyWtSzK6/dx2zg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819468;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=LSuVM0ZyPDj5MH2EIjB5ryAZasz08A6OH3gNkfUiIgQ=;
	b=gOBPKIJpLd+iOgtSHRcQ1qD2tn5oGlECUg2TudYkmOf5TdEP03QV3avIop5XbERDgZpq
	 4FAHy2OK3oJCNkn8kZzRckeclZh9BnjWGonPDh5FIdJJWRuIVaSSMCJyRiqgAhioSfSbj
	 UcANcfJwOH2GUNd14SBERE9OQwohxOi1T583TP4N/H8Eg++Etsisdtb0jfUWhr0W0avmG
	 nGjFHdBj47IwXwY9/UmtzqPXKRnQcqQZ6bOhCYbMS/cZUhYoOrfqCmBdzP0azaivbiHmT
	 VabnU3MQ8yd72MQRohdCKoL7KLy7qsxzJ+O2GdZqhcpW1fUFLOu3junDCaMfUxshtxg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796819468;
	bh=LSuVM0ZyPDj5MH2EIjB5ryAZasz08A6OH3gNkfUiIgQ=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=bPQc/qTAdY+mIZ099ptLbB5vAiMc4/5EF44M5SfHm1OGRAjL6ya2w3BqOlcHik4UA
	 8nbT7aMSqzuwv1Ikur1XI7Bh3n7PB6DlNMZVMkk2BR9rzIWFiBo+3HW6HbZH8UP9FL
	 xQtSLMXfe+/dxNQGFVvzd2CDAJpuAx9REmZS9kwF7Sp5fZWqbjmsqRgYWyQQ1JkMrS
	 FWQC3prBqwpziZJAQxBwiVTUbXXNR3Y36+CBzFGcrrNmQYYoITPNcAQbKDCpnagmzx
	 YJyNeHG5ZBF3JOpAaaxiPs8yAyzk94gFDnGTOIHlXBup1Gw2ORGCXQuU+5LSoaMU2i
	 GKLifwbfQ5vUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE31B404E8;
	Wed,  9 Dec 2026 12:31:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 61E89372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 12:31:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 53BF3404E0
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 12:31:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ABNwAQbeokt4 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 12:31:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 39E03404EE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 39E03404EE
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 12:31:04 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id B75A32C81B7D;
 Wed, 09 Dec 2026 13:31:02 +0100 (CET)
Message-ID: <7a164908-a3b8-4db2-9211-efba773a660d@bubu1.eu>
Date: Wed, 9 Dec 2026 13:31:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: =?UTF-8?B?0JvQtdC+0L3QuNC0INCu0YDRjNC10LIgKExlb25pZCBZdXJpZXYp?=
 <leo@yuriev.ru>, buildroot@buildroot.org
References: <20260511075813.2533548-1-leo@yuriev.ru>
Content-Language: en-US
In-Reply-To: <20260511075813.2533548-1-leo@yuriev.ru>
Subject: Re: [Buildroot] [PATCH] package/libmdbx: bump version to 0.13.12
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gNS8xMS8yNiAwOTo1OCwg0JvQtdC+0L3QuNC0INCu0YDRjNC10LIgKExlb25pZCBZdXJpZXYp
IHdyb3RlOgo+IFRoZSBzdXBwb3J0aW5nIHJlbGVhc2Ugb2YgYSBzdGFibGUgYnJhbmNoIHdpdGgg
YnVnIGZpeGVzLgo+IAo+IFNpbmNlIDIwMjYgbGlibWRieCBwcm9qZWN0IGhhcyBjaGFuZ2VkIGl0
cyBjb2RlIGRldmVsb3BtZW50IGFuZCBkaXN0cmlidXRpb24gbW9kZWwuCj4gUGxlYXNlIHNlZSBo
dHRwczovL2xpYm1kYnguZHFka2ZhLnJ1L3JlbGVhc2UvbGlibWRieC1yb2FkbWFwLUhOWTIwMjYt
ZW5nbGlzaC5wZGYKPiAKPiBCcmllZmx5LCBzaW5jZSAwLjEzLjExOgo+ICAgLSBGaXhlZCB0aGUg
Y291bnRpbmcgb2YgbmVzdGVkIHRyZWVzIGluIHRoZSBgbWRieF9jaGtgIHRvb2wgZm9yIGEgbXVs
dGktdmFsdWVzL2R1cHNvcnQgaGl2ZXM7Cj4gICAtIEZpeGVkIHN3YXBwaW5nIHRoZSBzaHJpbmsv
Z3Jvd3RoIHBhcmFtZXRlcnMgaW4gYSBEQi1nZW9tZXRyeSBpbiB0aGUgYG1kYnhfbG9hZGAgdXRp
bGl0eTsKPiAgIC0gRml4ZWQgYFNJR1NFR1ZgIGluIHRoZSBjYXNlIHdoZW4gYWxsIG1ldGEgcGFn
ZXMgYXJlIG5vdCBlbnRpcmVseSB1c2FibGU7Cj4gICAtIEZpeGVkIGluZm9ybWF0aW9uIGNvbGxl
Y3Rpb24gdmlhIGBrc3RhdCgpYCBmb3IgYm9vdGlkIG9uIFNvbGFyaXMgYW5kIHJlbGF0ZWQgcGxh
dGZvcm1zOwo+ICAgLSBGaXhlZCBhIHR5cG8gaW4gdGhlIGBTVF9FWFBPUlRFRGAgcHJvY2Vzc2lu
ZyBwYXRoIHRoYXQgYnJva2UgdGhlIGJ1aWxkIG9uIHBsYXRmb3JtcyB3aGVyZSB0aGUgbWVudGlv
bmVkIGZsYWcgaXMgZGVmaW5lZCBmb3IgYGZzdGF0dmZzKClgOwo+ICAgLSBGaXhlZCBtaXNzaW5n
IGVycm9yIGhhbmRsaW5nIG9mIGBOdFVubWFwVmlld09mU2VjdGlvbigpYCBhbmQgYG11bm1hcCgp
YCBpbnNpZGUgYG9zYWxfbXVubWFwKClgOwo+ICAgLSBGaXhlZCBgU0lHU0VHVmAgZHVlIHRvIGFu
IGF0dGVtcHQgdG8gY2xlYW4vb3ZlcndyaXRlIGEgY29ycnVwdGVkIG1ldGEgcGFnZSB3aGVuIG9w
ZW5pbmcgdGhlIGRhdGFiYXNlIGluIHJlYWQtb25seSBtb2RlOwo+ICAgLSBGaXhlZCByZXR1cm5p
bmcgYSB3cm9uZy91bmluaXRpYWxpemVkIGBtc19wc2l6ZWAgZmllbGQgd2hlbiB1c2luZyBgbWRi
eF9lbnVtZXJhdGVfdGFibGVzKClgOwo+ICAgLSBGaXhlZCBhZGp1c3Rpbmcgb2YgbmVpZ2hib3Ig
bmVzdGVkIGN1cnNvcnMgYWZ0ZXIgYSBkdXBzb3J0IGl0ZW0gZGVsZXRpb247Cj4gICAtIDIwIGZp
bGVzIGNoYW5nZWQsIDE5MSBpbnNlcnRpb25zKCspLCAyMTUgZGVsZXRpb25zKC0pCj4gCj4gQnJp
ZWZseSwgc2luY2UgMC4xMy4xMDoKPiAgIC0gRml4ZWQgdXNpbmcgb2YgdGhlIGlkZW50aWZpZXIg
YEVSUk9SX1VOSEFORExFRF9FUlJPUmAsIHdoaWNoIGlzIG5vdCBkZWZpbmVkIGluIG5ldyB2ZXJz
aW9ucyBvZiBXaW5kb3dzIFNESzsKPiAgIC0gRml4ZWQgbm9uLWNsb3Npbmcgb2YgREJJIGRlc2Ny
aXB0b3JzIGZvciB0YWJsZXMgY3JlYXRlZCBpbiBuZXN0ZWQgdHJhbnNhY3Rpb25zIHdoZW4gc3Vj
aCB0cmFuc2FjdGlvbnMgYXJlIGFib3J0ZWQ7Cj4gICAtIEZpeGVkIGV4dHJhIG1zeW5jL2ZzeW5j
IG9wZXJhdGlvbnMgZHVyaW5nIEdDIHJlY2xhaW1pbmcgaW4gYSBmdWxsIGRhdGFiYXNlOwo+ICAg
LSBGaXhlZCBzdWJvcHRpbWFsIHJlZHVjaW5nL21lcmdpbmcgb2YgaGlzdG9ncmFtIGl0ZW1zIGlu
IGFuIG91dHB1dCBvZiB0aGUgYG1kYnhfY2hrYCB0b29sOwo+ICAgLSBGaXhlZCBjdXJzb3Iocykg
ZmluYWxpemF0aW9uIGFmdGVyIG9uZXMgZXhwbGljaXRseSBjbG9zZWQgaW4gYSBuZXN0ZWQgdHJh
bnNhY3Rpb25zOwo+ICAgLSAxNTkgZmlsZXMgY2hhbmdlZCwgMTkxMSBpbnNlcnRpb25zKCspLCA2
NDIgZGVsZXRpb25zKC0pCj4gCj4gQnJpZWZseSwgc2luY2UgMC4xMy45Ogo+ICAgLSBUaGUgb3Jp
Z2luIHJlcG9zaXRvcnkgaGFzIGJlZW4gbW92ZWQgdG8gaHR0cHM6Ly9zb3VyY2VjcmFmdC5kZXYv
ZHFka2ZhL2xpYm1kYngsIGl0IGlzIHN0aWxsIG9wZW4gYW5kIHByb3ZpZGVkIHdpdGggZmlyc3Qt
Y2xhc3MgZnJlZSBzdXBwb3J0Owo+ICAgLSBUaGUgYnVmZmVyIGltcGxlbWVudGF0aW9uIGhhcyBi
ZWVuIHJlZmFjdG9yZWQgYW5kIG90aGVyIGltcHJvdmVtZW50cyBoYXZlIGJlZW4gbWFkZSB0byB0
aGUgQysrIEFQSTsKPiAgIC0gU2V2ZXJhbCBtaW5vciB3YXJuaW5ncyBhbmQgYnVncyBoYXZlIGJl
ZW4gZml4ZWQ7Cj4gICAtIEV4cGFuZGVkIHRoZSBzZXQgb2YgdGVzdHM7Cj4gICAtIDI2IGZpbGVz
IGNoYW5nZWQsIDEwMzcgaW5zZXJ0aW9ucygrKSwgOTk4IGRlbGV0aW9ucygtKQo+IAo+IEJyaWVm
bHksIHNpbmNlIDAuMTMuODoKPiAgIC0gU3VwcG9ydCBvZiBIYXJtb255IE9TOwo+ICAgLSBmaXhl
ZCBhc3NlcnRpb24gKEJNSSA+IDApIGluIGRlYnVnZ2luZyBidWlsZHMgZm9yIDMyLWJpdCBwbGF0
Zm9ybXM7Cj4gICAtIGZpeGVkIHJlZ3Jlc3Npb24gb2YgREIgZ3Jvd3RoIChubyBzaHJpbmtpbmcp
IGFmdGVyIHVzaW5nIGZhbGxvY2F0ZSgpIGZvciBgU0lHQlVTYCBwcmV2ZW50aW9uOwo+ICAgLSB3
b3JrYXJvdW5kIHRvIGF2b2lkIGBFQUdBSU5gIG9uIEFuZHJvaWQgYWZ0ZXIgYW4gYXBwbGljYXRp
b24gcmVzdGFydDsKPiAgIC0gMjQgZmlsZXMgY2hhbmdlZCwgMjYyIGluc2VydGlvbnMoKyksIDIy
NiBkZWxldGlvbnMoLSkKPiAKPiBCcmllZmx5LCBzaW5jZSAwLjEzLjc6Cj4gICAtIGVuYWJsZWQg
b2xkIExpbnV4IGtlcm5lbHMgc3RhcnRpbmcgZnJvbSAzLjE2Owo+ICAgLSBmaXhlZCB1bmV4cGVj
dGVkIGBTSUdCVVNgIGlzIG5vdCBlbm91Z2ggc3BhY2UgaW4gYSBmaWxlc3lzdGVtOwo+ICAgLSBm
aXhlZCBpbmFwcHJvcHJpYXRlL2lycmVsZXZhbnQgYE1EQlhfV0FOTkFfUkVDT1ZFUllgIHdoZW4g
dGhlIERCIHNpemUgaXMgbm90IHJvdW5kZWQgdG8gc3lzLWFsbG9jYXRpb24tZ3JhbnVsYXJpdHku
Cj4gICAtIDkgZmlsZXMgY2hhbmdlZCwgMTAxIGluc2VydGlvbnMoKyksIDM2IGRlbGV0aW9ucygt
KQo+IAo+IEZvciBtb3JlIGluZm9ybWF0aW9uIHBsZWFzZSBzZWUgW0NoYW5nZUxvZ10oaHR0cHM6
Ly9zb3VyY2VjcmFmdC5kZXYvZHFka2ZhL2xpYm1kYngvYnJvd3NlL0NoYW5nZUxvZy5tZD9yZXY9
c3RhYmxlKSBpbiB0aGUgYHN0YWJsZWAgYnJhbmNoLgo+IAo+IFNpZ25lZC1vZmYtYnk6INCb0LXQ
vtC90LjQtCDQrtGA0YzQtdCyIChMZW9uaWQgWXVyaWV2KSA8bGVvQHl1cmlldi5ydT4KPiAtLS0K
U29ycnkgZm9yIHRoZSBsb25nIGRlbGF5LiBBcHBsaWVkIHRvIG1hc3RlciwgdGhhbmtzIQpNYXJj
dXMKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRy
b290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1
aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
