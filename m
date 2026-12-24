Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E089E606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OTrdcrJh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B2F6280E9B;
	Thu, 24 Dec 2026 09:56:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zv1k-qi2Zx5z; Thu, 24 Dec 2026 09:56:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CF19B80D66
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798106208;
	b=nhAhgN99T1UP8TZ94B8E9aLYqR1RkJDfQxkDk/givwFiPjR8H0hLGZi6OLArLedtv6sJ
	 x2/dmmvj15vkh6nblcAYw1Th/c5z1i0IP+coUMY/R1MgU4LnuveBPNM6uLnA9AdONqakz
	 3QsuGxfSH5oSB0OQ6tRK3oW1nuWW8Sq/I3wAtv8tGFKXsQ9cCWao25hMxsmCFG4PeceiJ
	 6vMZQ5G+1mUOEyMcQzrWGEO10rYlehsjptKQzVi5st7HWQ5aYZm7GXOWzARsGmc42kRa2
	 QBKPikgG/GclB8PRjublLSq+h2f0waH4qBtgBpxkFgjmlSwIIXxRJXVar16uT34ES+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798106208;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Mime-Version:Date:Message-Id:Cc:To:X-Mailer:
	 References:In-Reply-To:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/bW9bXlr65UXNpdSARzda6qFUFqSSc5mHQaRIJ73Le4=;
	b=XpGBaUZRpa+yKehOmIXuzKzydMkXGG4IGGw9tZ8Yxfi43dLeQvP8VIzDjNtuCxB6saga
	 QGWVhiuzPgI3zI8jLzoMl8MCyk40iH7Bfn/muy+/WMUKahD29DHFE3nnLYdMhnUDfWMNd
	 qCiOPP3ALjtJQ3MudT7jw/xSz6uRdgfTTn4gsgkuNPATgY3FbDQ3DXPFe629MLL3teaPq
	 u0eEMAJKUgkRyixuDngIrfaCAKwO7JwlOt2pAUbVDNpwp/j0TxzW+3bMrnun0Nc1RaJre
	 HNCFPDXOFrUs4ROY+Du4vLDnvVS6RJPKeO/17J2uSubu+DDJNi9sRPTr0AtXOL9l/Jw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798106208;
	bh=/bW9bXlr65UXNpdSARzda6qFUFqSSc5mHQaRIJ73Le4=;
	h=Date:Cc:To:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OTrdcrJhNKOcW6C0JuLKi9ojkxot7DPElP59bliG/h8olBRKZXYZoK2J7gp+xUOy6
	 rFWt8kfmhd3qSfFb/RPwIC2aUyFRH7qrJExw/gUJ5ZVsXPu8yW78B9Y9j9dU9JcnH2
	 FISyW3W2ljlTe3FYPhGszQJK+Xy/nZRi2pjIyCKE0FP+NSXyENNQOFTlQWw/XOEYvl
	 8Nk2Eecso1OxNElYphEq2aak6W7FJfuDvRUzDFxYN1kHa/JdTp5xKV44v9m6Mjy64I
	 C8XIseMPV98n4tcNgaz5Ab9bDupBMuW9Jl2rHupL/kbNnxp5/UL2Zsv99+FrMPiVK+
	 4J37DdlYGgt+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF19B80D66;
	Thu, 24 Dec 2026 09:56:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D38996C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:56:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B98D580D66
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:56:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lf42eiP1PZVG for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:56:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CED0180C47
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CED0180C47
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:56:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 7994F4E41A84
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:56:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 46337604ED;
 Thu, 24 Dec 2026 09:56:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2A86B103C0F9C; Thu, 24 Dec 2026 10:56:40 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Thu, 24 Dec 2026 10:56:39 +0100
Message-Id: <DNSVG8H14ZAI.2G911765EBZEA@bootlin.com>
Cc: <buildroot@buildroot.org>
To: "Giulio Benetti" <giulio.benetti@benettiengineering.com>,
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20251016-openscap-v3-0-d7b28e958f5f@bootlin.com>
 <20251016-openscap-v3-4-d7b28e958f5f@bootlin.com>
 <179807062982.901642.5980314970044347638@benettiengineering.com>
In-Reply-To: <179807062982.901642.5980314970044347638@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 4/5] package/compliance-as-code: new
 package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Alexis_Lothor=C3=A9_via_buildroot?= <buildroot@buildroot.org>
Reply-To: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2l1bGlvLAoKdGhhbmtzIGEgbG90IGZvciByZXZpZXdpbmcgYW5kIHRlc3RpbmcgbXkgcGF0
Y2hlcywgYm90aCBvbiBDb0MgYW5kIHRoZQpweXRob24gcGFja2FnZXMgOikKCk9uIFRodSBEZWMg
MjQsIDIwMjYgYXQgMTowMyBBTSBDRVQsIEdpdWxpbyBCZW5ldHRpIHdyb3RlOgo+IEhpIEFsZXhp
cywKPgo+PiArCXNlbGVjdCBCUjJfUEFDS0FHRV9PUEVOU0NBUAo+Cj4gSSByZWJhc2VkIHRoZSBE
RVZFTE9QRVJTIGVudHJ5IGFuZCByYW4gb2xkZGVmY29uZmlnIHdpdGggeDg2LTY0IHVDbGliYwo+
IGFuZCBCUjJfUFRIUkVBRFNfTk9ORT15LiBLY29uZmlnIHdhcm5lZCBhYm91dCB1bm1ldCBkaXJl
Y3QgZGVwZW5kZW5jaWVzCj4gZm9yIE9wZW5TQ0FQLiBQbGVhc2UgZm9sbG93IHRoZSBjdXJyZW50
IE9wZW5TQ0FQIGNvbnN0cmFpbnRzLCBpbmNsdWRpbmcKPiBOUFRMLCBHQ0MgPj0gNyBhbmQgYXRv
bWljcywgYW5kIHVwZGF0ZSB0aGUgY29tbWVudCBhY2NvcmRpbmdseS4gVGhlCj4gbGliZ3BnLWVy
cm9yIGFyY2hpdGVjdHVyZSBjaGVjayBubyBsb25nZXIgbWF0Y2hlcyBPcGVuU0NBUC4KPgo+PiAr
Q09NUExJQU5DRV9BU19DT0RFX1ZFUlNJT04gPSAwLjEuNzcKPgo+IEkgcmFuIFRlc3RDb21wbGlh
bmNlQXNDb2RlIGZyb20gNS81IG9uIG1hc3Rlci4gR2VuZXJhdGluZwo+IGRlYmlhbjEyL3Byb2R1
Y3QueW1sIGZhaWxlZCBiZWNhdXNlIHNzZy9yZXF1aXJlbWVudF9zcGVjcy5weSBpbXBvcnRzCj4g
cGtnX3Jlc291cmNlcywgd2hpY2ggaXMgYWJzZW50IHdpdGggaG9zdCBzZXR1cHRvb2xzIDg0LjIu
MS4gSSBhcHBsaWVkCj4gdGhlIGZvbGxvd2luZyB1cHN0cmVhbSBjaGFuZ2UgdG8gdGhlIGV4dHJh
Y3RlZCAwLjEuNzcgdHJlZSBhbmQgcmVyYW4gdGhlCj4gdGVzdCBzdWNjZXNzZnVsbHkuIENvdWxk
IHlvdSBiYWNrcG9ydCBpdCBvciB1c2UgYSByZWxlYXNlIHRoYXQgaW5jbHVkZXMKPiBpdD8KPgo+
IGh0dHBzOi8vZ2l0aHViLmNvbS9Db21wbGlhbmNlQXNDb2RlL2NvbnRlbnQvY29tbWl0LzEyZjI1
MDNjNTE0ODQwMDVmMjlkYWQ3NWM4MDM5NTM1MmFjOGI2NjgKPgo+PiArQ09NUExJQU5DRV9BU19D
T0RFX01BS0VfT1BUUyA9IC1kCj4KPiBUaGlzIG9wdGlvbiBiZWxvbmdzIHRvIGJ1aWxkX3Byb2R1
Y3QuIFdpdGggdGhlIENNYWtlIHBhY2thZ2UKPiBpbmZyYXN0cnVjdHVyZSBpdCByZWFjaGVzIEdO
VSBtYWtlLCB3aGVyZSAtZCBlbmFibGVzIGRlYnVnIG91dHB1dC4gVGhlCj4gZ2VuZXJhdGUtc3Nn
LSQocCktZHMueG1sIHRhcmdldHMgYWxyZWFkeSBzZWxlY3QgdGhlIGRhdGFzdHJlYW1zIGZvcgo+
IG5hbWVkIHByb2R1Y3RzLiBQbGVhc2UgZHJvcCAtZCBhbmQgY2hlY2sgd2hhdCBnZXRzIGJ1aWx0
IHdoZW4gdGhlCj4gcHJvZHVjdCBsaXN0IGlzIGVtcHR5LCB3aGljaCBpcyB0aGUgZGVmYXVsdC4K
ClRob3NlIHNlcmllcyBhcmUgbXVsdGlwbGUgbW9udGhzIG9sZCBzbyBJIG5lZWQgdG8gcmVmcmVz
aCBteSBtZW1vcnkgb24KYWxsIG9mIHRoaXMsIEknbGwgcmViYXNlIHRob3NlIG9uIG1hc3RlciBh
bmQgdXBkYXRlIHRoZW0gYWNjb3JkaW5nbHksCmZvbGxvd2luZyB5b3VyIHJldmlldyBhbmQgb2Jz
ZXJ2YXRpb25zLgoKVGhhbmtzLCBhbmQgbWVycnkgZW5kIG9mIHllYXIKCkFsZXhpcwoKPiBCZXN0
IHJlZ2FyZHMKPiBHaXVsaW8KCgoKCgotLSAKQWxleGlzIExvdGhvcsOpLCBCb290bGluCkVtYmVk
ZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcKaHR0cHM6Ly9ib290bGluLmNvbQoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1h
aWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9v
dC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
