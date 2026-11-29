Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4FB606A31C
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 11:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hKgaeaKN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA69560658;
	Sun, 29 Nov 2026 11:00:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l5HAvJRxHsMi; Sun, 29 Nov 2026 11:00:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2401C6063E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795950013;
	b=Bt/nyAJkjoixwRcNSykC9mzaiI7f4BGJZSF0c1l/lBDQnaZRf6fHJJRD09uQ5AcoyziB
	 +aFlRUVLE3H0gHaX99a5CWe+Pv7CYnsPLUyH+x2Z04+kIReWlx81I6T4igBsk830E4GVV
	 9ZTxBE7UcReH+ZPc+pDE3ISp1h/n6wglYPZMywi7CzT5IfCPbqJfj2sk3rzhlpNdcKITQ
	 AK34O/ZybeSTeztnAfHb2XRViCBcOh79zvPVNsiFgl1nIK9EbogEE+wOeud9AtOTVVz2i
	 KLZNuC3nxNa8O7geWx/ocE4xHj2X3CunKbk3rnf5tpEM4QkBmq7IMfF6ArTqylEEVxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795950013;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:Date:X-Gm-Features:Message-ID:To:
	 Cc:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mgH+ZxpsJMK5fhqwPzmnlT2fX+17CLaYnAD78zpmqw8=;
	b=iTGAWg8crD/JbozHN4G+gVbry/SmNTr0fr43z5eHTWI0uTwfpg3WdgvQFd3nxkvXCoVP
	 z6jCiTSL4DkKd4SlUKo4bBEE/ZrPRRjdEPIB3Lsr5uFHm6Y+RGV5jvnuBdx91N0cdjm9p
	 grqOWVWrj/bMddTA0wZQ/z5geDq8spttRcCT+VqjMpe05P6ElU4Ywk+fadCnCIhEEWlLW
	 bgZ4uBp2PZwTudt4JUaa8oLx0iZaYQXVTWXmCDSgYAml4TafXAavLCI7EeGHVFbPk3Vvi
	 oF3dQFfXDTOBxAwr4QPzhvRdK8A44Ixb0XanzmY55mgrhGwJRj2KYdE5o6Vpz8fcpiQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795950013;
	bh=mgH+ZxpsJMK5fhqwPzmnlT2fX+17CLaYnAD78zpmqw8=;
	h=References:In-Reply-To:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hKgaeaKNjkEbZonier5Z0nw8UJV4jPTAq+qE+Fdi8ZkwpxLVzbB+vyZIhOeae4wcp
	 GQDybJcV0sdDog9Aq3sLtcGByMDmr7JlqD5hSJS90cJjd5oJpOJOiOHAY+Yg5J4+uy
	 MH1liIv9JnW5t5s1tuKMgWLnf6ND3yb1K1vfmDEP4kM77oxxtZHtMX6lBY7uknsBq8
	 Kmi16B4dyO8qUDF7P9nJmZKH6S+bU+OI6T9gcOPU4QB59cdvqo6jx2HtIcRsFixLZZ
	 WHdH1wVlb64UltjTl56fHr/Y2aV+zL+gfm0FbAeP8O2rpIleKEWea0iYMbTZhT4EOq
	 stx18nvEbG42Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2401C6063E;
	Sun, 29 Nov 2026 11:00:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B60EA3D9
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 11:00:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9C3CC4007E
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 11:00:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UnSZv5aKLISd for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 11:00:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6F82940048
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::534; helo=mail-ed1-x534.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x534.google.com (mail-ed1-x534.google.com
 [IPv6:2a00:1450:4864:20::534])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6F82940048
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 11:00:09 +0000 (UTC)
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6b87a92c17eso13353533a12.3
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 03:00:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795950008; x=1796554808;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qWi/d9SHoLcQF6cRM+vw0byOOuhuW9Baumh/H8Rj35s=;
 b=NRkeX2V4ouXC6/oo8acqRTHvHU/OerjiLS0Vi6aht5ENWGQDun53M6a5Hj/+E4OOec
 VEONHGklO8HH+gbjw319vfQVYeTcBNXaP7cP9ruAn6GtlPlzyUG2ikRnPNPf45kQlVzC
 mpKerF17YuZGwkz1QgjdnL4WQr8Jp2A0g1giaXKVUyUktGtSnyyiiPUgsdoqzu5SDAaw
 g+x/m9GnGyQ+vvScBlC8iVoBvSdIwaG+cM/1a/qiBo5FbzSYCCeU1XRHbDSpl+tY6oXu
 kvnhJmQ94N/oGIntHYzcF0EvoJvyCO+KGN6Mjcx+GccZwzaz49V60evU8dgXLMoUYp7X
 Zbfg==
X-Gm-Message-State: APuU4Z+UeSJdre+W5EhWO0g4RQfG6gG0r9gntYbCdzigpGarlJW9Kt1p
 2KhGNdCT7imW7+3IAelgdw6/AfJF1M2FUX9CHvHdq6lbKBa1hc+P2AI0KkiyIBPmjouWTnQFNlB
 MFfBPKvyIJpnR4/XbQlW/Unfhnm6dH5Q=
X-Gm-Gg: AZFdTZdw7f/K1i2cSADNhu1QGysXlHp+YB71K6u74Z4Kjnz8anVNETCiiQrl6lqJIHw
 d6QhDN0CHveLdeHVaXg/9GdZ6QyQ8BNHS0clixkZ7wovpxSvgBKaGuNMnMH+eWH4DM48MN1Cg8/
 pm1bi5PgdKTXsPuA1T0A7BrYvaZ8ycyj3UhYoJJNPOnoF6E2EJcph9RGlg779NFqap6oa8z9SiC
 1I1cmnfP/vG11Z+miePHgVaHCaHjQp1avweuKomOM6zvz8a9fSFJOIrnFOwz3H5kxhkqRP0E1Qv
 pMB5m2MyRx0hmZ2y9LTbdNC+q4bDA4oNEjpsma43IczjvT9oFpk/o0VhbFfrJJXdjPyGPBbSBXG
 45YVMIelROw7xaD3H97hTRBl3yof3VxeFL239FA==
X-Received: by 2002:a05:6402:1941:b0:6ba:7bee:e0b0 with SMTP id
 4fb4d7f45d1cf-6ba7beee4dfmr18371386a12.8.1795950007836; Sun, 29 Nov 2026
 03:00:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129032838.3265767-1-buildroot@bubu1.eu>
 <87bj78c5h2.fsf@dell.be.48ers.dk>
In-Reply-To: <87bj78c5h2.fsf@dell.be.48ers.dk>
Date: Sun, 29 Nov 2026 12:00:43 +0100
X-Gm-Features: Aa3M54o10wxA7_PGUY0hpZgWYX88SNqAUkwXqApb24leV6MHChMQcdTHcESJKWo
Message-ID: <CAGm1_ktUjroLE4CHQrb8_ccpBk9yWAEkP5Bd5-+dTje6gD+nWg@mail.gmail.com>
To: Peter Korsgaard <peter@korsgaard.com>
Cc: Marcus Hoffmann via buildroot <buildroot@buildroot.org>,
 Marcus Hoffmann <buildroot@bubu1.eu>, 
 Thomas Perale <thomas.perale@mind.be>
Subject: Re: [Buildroot] [PATCH] package/libopenssl: downgrade to 3.5.9 LTS
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUGV0ZXIsIGFsbCwKCk9uIFN1biwgTm92IDI5LCAyMDI2IGF0IDExOjEx4oCvQU0gUGV0ZXIg
S29yc2dhYXJkIDxwZXRlckBrb3JzZ2FhcmQuY29tPiB3cm90ZToKPgo+ID4+Pj4+ICJNYXJjdXMi
ID09IE1hcmN1cyBIb2ZmbWFubiB2aWEgYnVpbGRyb290IDxidWlsZHJvb3RAYnVpbGRyb290Lm9y
Zz4gd3JpdGVzOgo+Cj4gID4gMy42IGlzIGEgbm9uLUxUUyByZWxlYXNlIHdoaWNoIHJlYWNoZWQg
aXRzIGVuZCBvZiBsaWZlIG9uIDIwMjYtMTEtMDEuCj4gID4gMy42LjUgKDIwMjYtMDktMjkpIGlz
IHRoZXJlZm9yZSB0aGUgbGFzdCByZWxlYXNlIG9mIHRoYXQgc2VyaWVzOiB0aGUKPiAgPiBvcGVu
c3NsLTMuNiBicmFuY2ggaGFzIHJlY2VpdmVkIG5vIGNvbW1pdHMgc2luY2UgMjAyNi0xMC0yOSwg
aXQgaGFzIGJlZW4KPiAgPiBkcm9wcGVkIGZyb20gT3BlblNTTCdzIENJLCBhbmQgdGhlIGZpeGVz
IHB1Ymxpc2hlZCBvbiAyMDI2LTEyLTAxIGZvciB0aGUKPgo+ICJQdWJsaXNoZWQiIHNvdW5kcyBs
aWtlIGl0IGhhcyBhbHJlYWR5IGJlZW4gZG9uZSwgc28gSSByZXdvcmRlZCB0aGlzIHRvCj4gInNj
aGVkdWxlZCBmb3IiLgo+Cj4gV2hpbGUgdGhlIHVwY29taW5nIHNlY3VyaXR5IGZpeGVzIGFyZSBh
bGwgdGFnZ2VkIHdpdGggbG93IHNldmVyaXR5LCBJCj4gYWdyZWUgdGhhdCBpdCBkb2VzIG5vdCBt
YWtlIGFueSBzZW5zZSB0byB1c2UgdGhlIEVPTCdlZCAzLjYgc2VyaWVzLAo+IGVzcGVjaWFsbHkg
d2l0aCAyMDI3LjAyIGJlY29taW5nIG91ciBuZXcgTFRTIHJlbGVhc2UsIHNvIGNvbW1pdHRlZC4K
Pgo+IE9uY2UgMjAyNy4wMiBpcyBvdXQgdGhlbiB3ZSBtYXkgd2FudCB0byBoYXZlIGEgbG9vayBh
dCBtb3ZpbmcgdG8gb3BlbnNzbAo+IDQueC4KClNob3VsZCB3ZSBhbHNvIG1vdmUgTWJlZFRMUyB0
byA0LjEgYnJhbmNoIGFzIDMueCBicmFuY2ggaXMgc3VwcG9ydGVkCm9ubHkgdGlsbCAwMy4yMDI3
LgoKWWVnb3IKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
YnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xp
c3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
