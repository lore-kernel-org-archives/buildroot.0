Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87544606A508
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rX9RTDA8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 64820606D7;
	Tue, 29 Dec 2026 16:23:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N43uG6-CqTov; Tue, 29 Dec 2026 16:23:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 82060606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798561403;
	b=lrjFjxjFDfQRYP2m8rK5jvDIFz/WbegWe21bTRrezw4OME5sMZsKiLNjEnS43yS2TEo5
	 X0xyVML3amV6p9jCXAkQBT2g4VcFZGRA9GDpjrK7qyxEilnCAfeS/C4G8wayZZANyS7+d
	 SpQlNPkWvcNKyhH2eXJG37VzAV1Cw4qL3YOXTrZ++P+rEiSOjW2DM6N8T4pkVJebhQBoY
	 6Y6mS1xualZ63+clSKrCiMpv4vUYWDhL7LRLZaCImdIuR7GSavje/KE/uK4RmSJu1mjXY
	 o8/a5ol6RP1w0FtzE1Kgsb2qR1T+6hvrCsMgH68FuOAu5ItqY3mFEu3CWgxuhhl/GGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561403;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+itSIuhqPl/2PiqewJOpFPTavOu7B3N1iq9Duc9ErJU=;
	b=RI4qojsy5eWxhGAddVuEE+2VIc/mpbHBWt2Xwsrze4Tsfty9+y4afmiv/dtTIo6xXAeD
	 12AbFt36WY+bDXv5fjT16D2GaHCRLoBcJKcdKLonZRrbFzS41FHq9GXNCzc9KtuHcv9d5
	 0hpWUppJUMzKFLtqToJP+AK5tplVwjn8lZ3P+TRCdqDAHDBSI323zkQABcHtSkbeDV1AO
	 rNZgOckvr1JmSF+UjeKl5oUlIXLsuoJTXvD0+OgiX4+aUaioEsmvunLIuT5oofNkw/8dH
	 Tl+zkUn70fSJpVi0qKW4v+1yIQ7tELtdIliLA7tet9HppQ96M4GVesECKS16pb/+7hw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798561403;
	bh=+itSIuhqPl/2PiqewJOpFPTavOu7B3N1iq9Duc9ErJU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rX9RTDA8V5dlw+Jfr+GQTPL4sgwOg2vCITgdqLdt+C8DR+BOuKEvMSK/aFtPggjWv
	 rCYJ0r7wzlLAKuTtmxJhO41vbiTzyiGXO2sWti4uunOWDnseJaUeNAABueZmxSBcGd
	 xjgL7ocBa2UEphDfknlEH18fJZZEHqw2DGtj+eWqsMgDVkthyxtHqrZuiM5AbwJexL
	 2zt1C4OQbpYZtGH8ova1iGvthkCN8ttg1/NmjgJeafW4Du7kgGx5C0e1XWU48gR2jf
	 Cxupx7fMV3f8fGGDIjpdpoVP0JX5hOmhT6sVt7E4jrByOCtD1a/xLJU/v+a/ebXmxx
	 1nLgAMCaOnQ3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 82060606E5;
	Tue, 29 Dec 2026 16:23:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6549C49E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:23:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 491C240372
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:23:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GGZV-LC1cPjA for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:23:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 34DDC402DE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 34DDC402DE
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:23:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 95F7CC17B6A
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:23:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 46CEB60772;
 Tue, 29 Dec 2026 16:23:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C55E111550051; Tue, 29 Dec 2026 17:23:16 +0100 (CET)
Date: Tue, 29 Dec 2026 17:23:16 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, 
 Ignacy =?utf-8?B?R2F3xJlkemtp?= <ignacy.gawedzki@green-communications.fr>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <azPecLTJM9xDACGy@windsurf>
References: <xxphlblukou5lkvmaskvh5ojthysbluh7shjhw6fyjd4csqnna@oyjufu7hs4wm>
 <20261229160823.1170167-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229160823.1170167-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3] package/libcurl: use certificate bundle
 conditionally
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMjksIDIwMjYgYXQgMDU6MDg6MjNQTSArMDEwMCwgQW5nZWxvIENvbXBhZ251
Y2NpIHdyb3RlOgo+IEZyb206IElnbmFjeSBHYXfEmWR6a2kgPGlnbmFjeS5nYXdlZHpraUBncmVl
bi1jb21tdW5pY2F0aW9ucy5mcj4KPiAKPiBDb25maWd1cmUgd2l0aCAtLXdpdGgtY2EtYnVuZGxl
IG9wdGlvbiBvbmx5IGlmIHBhY2thZ2UgY2EtY2VydGlmaWNhdGVzCj4gaXMgc2VsZWN0ZWQsIG90
aGVyd2lzZSBjdXJsIHdpbGwgZmFpbCBjb25uZWN0aW5nIHdpdGggSFRUUFMsIHNpbmNlIHRoZQo+
IHNwZWNpZmllZCAvZXRjL3NzbC9jZXJ0cy9jYS1jZXJ0aWZpY2F0ZXMuY3J0IGZpbGUgZG9lcyBu
b3QgZXhpc3QuCj4gCj4gQSBzeXN0ZW0gdGhhdCBoYXMgaXRzIG93biBidW5kbGUgYXQgdGhhdCBw
YXRoLCB3aXRob3V0IHRoZQo+IGNhLWNlcnRpZmljYXRlcyBwYWNrYWdlLCBtdXN0IG5vdyBzZXQg
aXQgd2l0aCAtLWNhY2VydCBvcgo+IENVUkxfQ0FfQlVORExFLgo+IAo+IEZpeGVzOiA1YTYzZWUz
YzA5ICgicGFja2FnZS9saWJjdXJsOiBhbHNvIHNwZWNpZnkgdGhlIENBIGJ1bmRsZSBsb2NhdGlv
biIpCj4gCj4gU2lnbmVkLW9mZi1ieTogSWduYWN5IEdhd8SZZHpraSA8aWduYWN5Lmdhd2Vkemtp
QGdyZWVuLWNvbW11bmljYXRpb25zLmZyPgo+IFJldmlld2VkLWJ5OiBHaXVsaW8gQmVuZXR0aSA8
Z2l1bGlvLmJlbmV0dGlAYmVuZXR0aWVuZ2luZWVyaW5nLmNvbT4KPiBUZXN0ZWQtYnk6IEdpdWxp
byBCZW5ldHRpIDxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPgo+IENvLWRl
dmVsb3BlZC1ieTogQW5nZWxvIENvbXBhZ251Y2NpIDxhbmdlbG8uY29tcGFnbnVjY2lAZ21haWwu
Y29tPgo+IFNpZ25lZC1vZmYtYnk6IEFuZ2VsbyBDb21wYWdudWNjaSA8YW5nZWxvLmNvbXBhZ251
Y2NpQGdtYWlsLmNvbT4KCkFwcGxpZWQgdG8gbWFzdGVyLCB0aGFua3MhCgpCZXN0IHJlZ2FyZHMs
CgpUaG9tYXMgUGV0YXp6b25pCi0tIApUaG9tYXMgUGV0YXp6b25pLCBjby1vd25lciBhbmQgQ0VP
LCBCb290bGluCkVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcgYW5kIHRyYWlu
aW5nCmh0dHBzOi8vYm9vdGxpbi5jb20KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290
Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJv
b3QK
