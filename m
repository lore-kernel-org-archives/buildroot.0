Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2076606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 10:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hQfYSKOs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99BD840589;
	Tue,  8 Dec 2026 10:48:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7s4s9frlfM2R; Tue,  8 Dec 2026 10:48:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B7A42405BF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796726907;
	b=j3+rvHfw0NMaQyUxrz/JKWZeSH1kTvj7IOCSbQ+TOMvIXotTPVLp5ZGMv4Vnj4zp6J+q
	 MYFQL9Kx66fN9nbfIKTTxcbnFV/MsdmpTxAa5vHCfqMN6LB3utpC0pRij6Dg5jrD2YN8B
	 pypywAuFlkH6TEmrW1LfHngSpmEl/04fXYv5fAX2ezQrrq3wCBQIK4HXNVBuQP6P7DxMZ
	 3SO+y6jgGc5xsG8wwjvHh9KZfZZEOrMqc7ZosYLMx3UdPlhgTHuN4RSNq/fPB18Krdl6r
	 TrTQlWzj3W5fnTRmcUDLrDQrnhR4QRodDNXsM3Tllssy7xrQlPE+MDjJk5xt1B/89Wg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796726907;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 References:Content-Language:Cc:In-Reply-To:X-Last-TLS-Session-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=uhQ8qpsVorSXYFhX0sBpJZ/Ukxbb+RpBluFPakNA7b8=;
	b=UsyTTcZe9JPAa++1/XYTsOeR1q7v5NAr0OF5oy72UBQPvb0gaGGztyMIm7X+zlgov1zC
	 fSfOQvyDqiacB98eCdrCMgfCMTcfEKamKS50yCo+4PqYhyDFyNuKPASexeEeWHUAmAdrc
	 h5/QWo2MnVngAH+a01rZ/PyhMjuJ63L95NIPBtQepX3FXy8/T+78ObdCZ+8qk6KO4PmHQ
	 3OF4NrZP/OONIGdgAgTCc1pGvXYR9ZkQb6YSugSkdx/eJxbaYXJayABSlNseHusjBz/CL
	 cGoKOdpMb0dB0FOhHx6B9AQbTb2NGX9HdcNfZMyq4qfs7FMTNLDwE0LVFJkicky7oMg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796726907;
	bh=uhQ8qpsVorSXYFhX0sBpJZ/Ukxbb+RpBluFPakNA7b8=;
	h=Date:To:References:Cc:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hQfYSKOsS/ZVuriHpcWj8bVIr9BgYhpGXGf9kn70w7EobLBfpkVsj5I5xCNx+fpE8
	 9xBQfS2OIa2UdkUXE2y0Wh064xQbatuxb2lBURodMUUUHTMwBBBq5GrwiN4vYdsCgn
	 IrlvAb7QWRTRcV7q8TrRnaHQ6uyjD/NjvTqBRYayr65cnT0EItK7fxzqwVGU/OjFCu
	 BRTO+2rT97v8GH3/76WHuSM9bMqi7rDZG/78Q6AXpA8ZtmRIXMxHx6nAFIVLWW0oL8
	 Bc7uloFR9a2zhYz7c/NmsUigUJCLiSg9gUY44L6NQYwCcMLgMDNVGudMlOE0dd9Kfh
	 5yGimWPyfBS8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B7A42405BF;
	Tue,  8 Dec 2026 10:48:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 238E52BD
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 10:48:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 09E10808E7
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 10:48:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XlIwg6kMC_lM for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 10:48:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9529D808C6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=kory.maincent@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9529D808C6
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 10:48:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B834E1A196E;
 Tue,  8 Dec 2026 10:48:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 849A060259;
 Tue,  8 Dec 2026 10:48:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2D6B611EA15EC; Tue, 08 Dec 2026 11:48:13 +0100 (CET)
Message-ID: <e44949ab-9248-4011-a282-897a94f89f18@bootlin.com>
Date: Tue, 8 Dec 2026 11:48:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
To: Arnout Vandecappelle <arnout@rnout.be>, buildroot@buildroot.org
References: <20260202174403.E53BD8645B@busybox.osuosl.org>
Content-Language: en-US
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, thomas.perale@mind.be,
 titouan.christophe@mind.be
In-Reply-To: <20260202174403.E53BD8645B@busybox.osuosl.org>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [git commit] {linux,
 linux-headers}: split hash file in before and from 6.17
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Kory Maincent via buildroot <buildroot@buildroot.org>
Reply-To: Kory Maincent <kory.maincent@bootlin.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAyLzIvMjYgMTg6NDMsIEFybm91dCBWYW5kZWNhcHBlbGxlIHZpYSBidWlsZHJvb3Qgd3Jv
dGU6Cj4gY29tbWl0OiBodHRwczovL2dpdC5idWlsZHJvb3QubmV0L2J1aWxkcm9vdC9jb21taXQv
P2lkPTBlM2RkYzlkYzg1ZTI5Y2QwMDMzOGNjNzllYTRiZTFkNjM0YTc1YmEKPiBicmFuY2g6IGh0
dHBzOi8vZ2l0LmJ1aWxkcm9vdC5uZXQvYnVpbGRyb290L2NvbW1pdC8/aWQ9cmVmcy9oZWFkcy9t
YXN0ZXIKPiAKPiBJbiBsaW51eCA2LjE3LCB0aGUgbGljZW5zZSBmaWxlIExJQ0VOU0VTL3ByZWZl
cnJlZC9HUEwtMi4wIHdhcyBtb2RpZmllZC4KPiBBcyBhIHJlc3VsdCwgYWxzbyBpdHMgaGFzaCBj
aGFuZ2VkLCBhbmQgdGhlIGhhc2ggd2FzIGR1bHkgdXBkYXRlZCBpbgo+IGNvbW1pdCBkNmMwZjAw
MTViNGQ0NjljYjhlNGU1OTBlNDRlMjIxZDg2NjA0MjRjLiBPZiBjb3Vyc2UsIHRoaXMgaXMgb25s
eQo+IHZhbGlkIGZvciBrZXJuZWwgdmVyc2lvbnMgZnJvbSA2LjE3IC0gYnV0IGF0IHRoZSB0aW1l
LCB3ZSBvbmx5IHNldAo+IExJTlVYX0xJQ0VOU0VfRklMRVMgZm9yIHRoZSBsYXRlc3Qga2VybmVs
IHZlcnNpb24sIG5vdCBmb3IgYW55IG90aGVyCj4ga2VybmVsIHZlcnNpb25zLgo+IAo+IFNpbmNl
IGNvbW1pdCAzMDVhMmQ5MTczMWZhZGU0NWYzNWMyNTljYjAxMmJkZjE3ZThkYmViLCB3ZSBhbHNv
IHNldAo+IExJTlVYX0xJQ0VOU0VfRklMRVMgZm9yIGFsbCBvdGhlciB2ZXJzaW9ucywgaW5jbHVk
aW5nIGUuZy4gdGhlIENJUAo+IHZlcnNpb25zLiBTaW1pbGFybHksIHdlIG5vdyBzZXQgTElDRU5T
RV9GSUxFUyBmb3IgYWxsIGxpbnV4LWhlYWRlcnMKPiB2ZXJzaW9ucy4gVGh1cywgdGhlIGhhc2gg
Y2hlY2sgb2YgdGhlIGxpY2Vuc2UgZmlsZSBmYWlscyBmb3IgYWxsIG9sZGVyCj4ga2VybmVsIHZl
cnNpb25zLgo+IAo+IEZpeCB0aGlzIGJ5IHNwbGl0dGluZyB0aGUgaGFzaCBmaWxlIGluIHR3byBo
YXNoIGZpbGVzOiBiZWZvcmUtNi4xNyBhbmQKPiBmcm9tLTYuMTcuIFdlIGtlZXAganVzdCB0d28g
aGFzaCBmaWxlIHJhdGhlciB0aGFuIGEgc2VwYXJhdGUgb25lIGZvcgo+IGVhY2ggdmVyc2lvbiB0
byBsaW1pdCB0aGUgbnVtYmVyIG9mIGZpbGVzIHRoYXQgbmVlZCB0byBiZSB1cGRhdGVkIHdoZW4K
PiBidW1waW5nIGtlcm5lbCB2ZXJzaW9ucy4gQ3JlYXRlIHN5bWxpbmtzIGZvciBhbGwgdGhlIENJ
UCB2ZXJzaW9uIGluCj4gbGludXggYW5kIGZvciBhbGwgc3VwcG9ydGVkIHZlcnNpb25zIGluIGxp
bnV4LWhlYWRlcnMuCj4gCj4gSW5jbHVkZSB0aGUgQ0lQIHZlcnNpb25zIGFzIHdlbGwgZm9yIGxp
bnV4LWhlYWRlcnMuIFRoZXkgYXJlIHVzZWQgd2hlbgo+IHRoZSBrZXJuZWwgaXMgc2V0IHRvIHRo
ZSBDSVAgdmVyc2lvbiBhbmQgbGludXgtaGVhZGVycyB0bwo+IHNhbWUtYXMta2VybmVsLgoKSGVs
bG8sCgpDYW4geW91IGJhY2twb3J0IHRoaXMgcGF0Y2ggdG8gdGhlIExUUyBicmFuY2g/CkkgdGhp
bmsgcGVvcGxlIHVzaW5nIHRoZSBMVFMgYnJhbmNoIHdpbGwgdXBkYXRlIHRoZWlyIExpbnV4IHRv
IHZlcnNpb24gCm5ld2VyIHRoYW4gNi4xNy4gV2l0aG91dCBpdCBJIGFtIGZhY2luZyBhIGhhc2gg
Y2hlY2sgZXJyb3IuCgpUaGFua3MuCgpSZWdhcmRzLAotLSAKS8O2cnkgTWFpbmNlbnQsIEJvb3Rs
aW4KRW1iZWRkZWQgTGludXggYW5kIGtlcm5lbCBlbmdpbmVlcmluZwpodHRwczovL2Jvb3RsaW4u
Y29tCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWls
ZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMu
YnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
