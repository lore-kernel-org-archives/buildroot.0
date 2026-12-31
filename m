Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07420606A683
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 11:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bvIARQUn;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=hXxunJj3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7BB0660762;
	Thu, 31 Dec 2026 11:20:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gO__X2eXY69v; Thu, 31 Dec 2026 11:20:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 849976071B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798716006;
	b=gXnol25GMeul0ajPMVFxMYC/vf5drkQahCEiymJIb79IDe5mgga0eyfmu+I+OB5AcAZO
	 mzICnCxE7itBlX33VnuEj4dM/SSsiyoAE9/DJN71WUa7FzBu39NxGpwVQOWM9zNEwHNuH
	 buGSuSWFn7O0oEM0qqO6AmPisVul7jlZTtSm7UXqeAWbi5Ck1x+MemT9siRzSXWAbwBFk
	 KbaW4agpK5a9JQd8nr16QMK7tnQigz8f8n/93Pbsyr9yHxlts1waJnDQb3Dp7cJxiSkIq
	 Ztj1AgJAhWu7+hdWgn8ihvqSWWew0qEWr2pgtVA22HXg848vG/t88OAiSMEyd/56wGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798716006;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=bSXrcgGPT/Bvmc6Mq5J1G+A/2jETSYdXXgPi/nmXCsA=;
	b=nyStdFNLgEZ5zQAVGCRDhAm0qvVVqCltruYsJOazxeBHwkAUrao7T0/Zu8YHKw25ZI3k
	 G6LFjs6ttrurGN1IUYiMtmyi7ntbevlCJW4JtMC5GY9sKiYtn3CJF3TShiQ5PtFks1bEm
	 HdJKJYVTQB2OzvcDJrFOYLedT8t4auGjjlJM1xr9qPgVmM+/NPd2TX6zWm9XBXEHcSAUj
	 iWmCjnWJLwafSehxdXy/tctFOWSKDX6uvVk7lRg/AiPsRi5Y1glicvQguB0sL9HOETavA
	 JuT4nm9sTzJagg37o9oOPGRktYOhgWPhHU2UDFcTd/ihKr5G8JrDbX70grNA1ueRfSA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=hXxunJj3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798716006;
	bh=bSXrcgGPT/Bvmc6Mq5J1G+A/2jETSYdXXgPi/nmXCsA=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bvIARQUny5+E7eFhqnnPwoL/Eb5SKHGRY2KionJfSKa/rDeFVjdsX/MnaiM/V3Tx7
	 MaLCpIGC82Exg0DHTWz1B4/1t7reWjjUI0Mg8ci+XR0TShHfQh3e/cb3BUdsKgYiU0
	 sY3wfzLC4u3+PAuCL/oNnfe1nL3R8MRnsVIfzUezING7WQWozTMyzMJ3JWuTDXUY54
	 k/QN3DYKQ+fG1GMD5Gx8cv0FTASxhxk1wBXCMY4fk4rBgcceinbhsjjGJUnxZHE2oJ
	 SGQRp5WLSKzZkHDbdbOGx9oGd7R1Vbkr+9YXPJSufWzvH/HkYSMF4hEKi7HcGRqD3t
	 I97r8a4f+4vTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 849976071B;
	Thu, 31 Dec 2026 11:20:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DCB6D33E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:20:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CEA3D6071B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:20:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id igtMO5ztQNgh for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 11:20:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9AA7060663
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132e; helo=mail-dy1-x132e.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=hXxunJj3
Received: from mail-dy1-x132e.google.com (mail-dy1-x132e.google.com
 [IPv6:2607:f8b0:4864:20::132e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9AA7060663
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:20:03 +0000 (UTC)
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-387486ad5abso15233799eec.0
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 03:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798716002; x=1799320802;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sE9KJ88meCYCg7pJ+Mg0DJDgyKpxjjrUSWf5edaulME=;
 b=hXxunJj33J/87agJf6RuPMSnxq8bCjgQA5TBY8DPEyEy+yRGjjfmm66lQC+60mCIEd
 2tclOnhNwobfcP4y7+9sElT3+igRst4jBTdRM/XD3W3m7H4tgqF5kBjaOSbmgvo+DRAX
 RKQ11eySKXVjRxe4/aNFgNT/vJv4utrLUq4+Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798716002; x=1799320802;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sE9KJ88meCYCg7pJ+Mg0DJDgyKpxjjrUSWf5edaulME=;
 b=E2KW37uijJii0Q8n5IL0aRyGepNXeJb6q8ZVLJIoiOLz7cMqozG/zM/0JwdAugz4ba
 nT3+3dXrJ0LOSwfIkIiM+62wQYbYqXp2HS4DnQ9l1D83Iw9OLV6VPQKTpwQ0eJt5+v13
 itwBecrkKkHOhPF93uEHm77iAc+8GFTO8qnGyfZCqijrCjMMEZZ3dc2+7KhXZ42YNymO
 GiCmAPNmELbJNa+VdcNvfbAyr1cxHKm3Kgg6VFD4AgvDMSeNnyxAKC6Fs7ns+q5fRx2P
 DILrKmVdtMEdS+/bU8GJJ6NaG6jWqDpVYo/NWE6idPID3K7zeObxHo53tG2cguiTdPJL
 sEbw==
X-Gm-Message-State: AB4q+uHLqn5ENfCPX1lHW5Vv4VyKZjqlCDpqhb/TlsyDshC6BO7qF9M3
 ivuCV1C7aSVFZno/R8ysOId/Kyk/1zJCtIs8ZdEaMjQbxcPzzWv/LS7ks0Bl6TBjPzsTYHxf3oM
 +ADiT3LA8/JFs06izTKbpQxcpiaed0SpnBpm4j1zWDePWXHL89vlrqAI=
X-Gm-Gg: AZFdTZfn3Lt3WD3zv4uQR5Onj8T3vlaD+RsHcMT6wrUcN/6o5GTDRuFbdWjJR8oOaHh
 p1QlVrzb1G7SWFCLHTBN4VGGSCCB69P8GaRGfi2QXoMqCc4S/LGiHNN7584HXbz+gBjqtPSq+CC
 a/9hvKOxVRWXsh6coz/7Ej9doVHDvsHUhga+Z3Gcx+veo97f632VhWk5WinpQ7C55XKHafiYXaL
 i0xCGMOhDx6Jn+PiVPMF+P/xll40H3kUUdua4lyNbk5bsnE9cct3K2V2gPHXn7BKQOq41z+NzFW
 ohtq4XbYjdfFkA8pSjqK0M14XvTNvipyrGnNAWkCuP2PjeMmkX8hMjNSabhtaajTBXHhEYPN4J/
 tqRAsYIS+jPLG6Q3dEALATBgrDCqbogbsXUzFqfdpm3MR2rCXP4cVz+qJwwEfBQOcQwLjAjjl/t
 Bi+soVVMRd+XBAIw==
X-Received: by 2002:a05:7300:2d15:b0:389:a95f:28ed with SMTP id
 5a478bee46e88-38b18345f18mr44451061eec.11.1798716002219; Thu, 31 Dec 2026
 03:20:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-3-michael@amarulasolutions.com>
 <azY4LrH3eSJNxnVw@windsurf>
In-Reply-To: <azY4LrH3eSJNxnVw@windsurf>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Thu, 31 Dec 2026 12:19:50 +0100
X-Gm-Features: Aa3M54p1yDiqBgSQfgyMwSCq52NjSeLjuCkQMLmku6wGocThvxbfmFpM3KlsmUk
Message-ID: <CAOf5uwn_hgaNS4tEfH1J_TAsd6WZ9d2wdHWEu6rX8yzCToN_2g@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Subject: Re: [Buildroot] [PATCH v3 02/29] sstate-cache: add deterministic
 package state signature script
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVGhvbWFzCgpPbiBUaHUsIERlYyAzMSwgMjAyNiBhdCAxMjoxMuKAr1BNIFRob21hcyBQZXRh
enpvbmkKPHRob21hcy5wZXRhenpvbmlAYm9vdGxpbi5jb20+IHdyb3RlOgo+Cj4gT24gV2VkLCBE
ZWMgMzAsIDIwMjYgYXQgMDE6NDg6MDBQTSArMDEwMCwgTWljaGFlbCBUcmltYXJjaGkgd3JvdGU6
Cj4KPiA+ICsjIE5PVEU6IHRoZSB0cmFpbGluZyAnPScgb3IgcHJlZml4IG1hdGNoIGVuc3VyZXMg
d2UgbWF0Y2ggdGhlIHJlc29sdmVkIHZhbHVlCj4gPiArIyBsaW5lIChlLmcuIEJSMl9HQ0NfVkVS
U0lPTj0iMTUuMy4wIiksIG5vdCB0aGUgY2hvaWNlIG1lbnUgZW50cnkKPiA+ICsjIChCUjJfR0ND
X1ZFUlNJT05fMTVfWD15KS4KPiA+ICtDT05GSUdfS0VZX1BSRUZJWEVTPSgKPiA+ICsgICAgIkJS
Ml9BUkNIPSIKPiA+ICsgICAgIkJSMl9FTkRJQU49Igo+ID4gKyAgICAiQlIyX0JJTkZNVF8iCj4g
PiArICAgICJCUjJfR0NDXyIKPiA+ICsgICAgIkJSMl9CSU5VVElMU18iCj4gPiArICAgICJCUjJf
RVhUUkFfR0NDX0NPTkZJR19PUFRJT05TPSIKPiA+ICsgICAgIkJSMl9FWFRSQV9CSU5VVElMU19D
T05GSUdfT1BUSU9OUz0iCj4gPiArICAgICJCUjJfVE9PTENIQUlOX0JVSUxEUk9PVF8iCj4gPiAr
ICAgICJCUjJfVE9PTENIQUlOX0VYVEVSTkFMXyIKPiA+ICsgICAgIkJSMl9UT09MQ0hBSU5fVVNF
U18iCj4gPiArICAgICJCUjJfVE9PTENIQUlOX0hFQURFUlNfIgo+ID4gKyAgICAiQlIyX0tFUk5F
TF9IRUFERVJTXyIKPiA+ICsgICAgIkJSMl9PUFRJTUlaRV8iCj4gPiArICAgICJCUjJfUElDX1BJ
RSIKPiA+ICsgICAgIkJSMl9TU1BfIgo+ID4gKyAgICAiQlIyX0ZPUlRJRllfIgo+ID4gKyAgICAi
QlIyX1JFTFJPXyIKPiA+ICsgICAgIkJSMl9TSEFSRURfTElCUyIKPiA+ICsgICAgIkJSMl9TSEFS
RURfU1RBVElDX0xJQlMiCj4gPiArICAgICJCUjJfU1RBVElDX0xJQlMiCj4gPiArICAgICJCUjJf
RU5BQkxFX0RFQlVHIgo+ID4gKyAgICAiQlIyX0RFQlVHXyIKPiA+ICsgICAgIkJSMl9TVFJJUF8i
Cj4gPiArICAgICJCUjJfSU5JVF8iCj4gPiArICAgICJCUjJfUkVQUk9EVUNJQkxFIgo+ID4gKyAg
ICAiQlIyX1BFUl9QQUNLQUdFX0RJUkVDVE9SSUVTIgo+ID4gKyAgICAiQlIyX1RBUkdFVF9PUFRJ
TUlaQVRJT049Igo+ID4gKyAgICAiQlIyX0dMT0JBTF9QQVRDSF9ESVI9Igo+ID4gKykKPgo+IFNv
bWUgYWRkaXRpb25hbCB0aG91Z2h0IG9uIHRoaXMuIEluIG9yZGVyIHRvIG1ha2UgdGhpcyBzYWZl
LCBpbnN0ZWFkCj4gb2YgcHJvdmlkaW5nIGEgbGlzdCBvZiBvcHRpb25zIHRoYXQgc2hvdWxkIGJl
IHBhcnQgb2YgdGhlIGhhc2gsCj4gc2hvdWxkbid0IHdlIGhhc2ggKmFsbCogb3B0aW9ucywgZXhj
ZXB0IHRoZSBvbmVzIHRoYXQgd2Uga25vdyBoYXZlIG5vCj4gaW1wYWN0IG9yIGFyZSBzZXBhcmF0
ZWx5IGhhbmRsZWQgKEJSMl9QQUNLQUdFXyosIEJSMl9UQVJHRVRfKiwgZXRjLikgPwo+CgpJJ20g
Y29sbGVjdGluZyB0aGUgY29uY2VybiBpbiBhbGwgdGhlIHBhdGNoZXMgdG8gYWRkcmVzcyBieSB0
aGUgZW5kLgpJZiB5b3Ugd2FudCBJIGNhbiBzdGFydCBhbHJlYWR5Cm9uIHY0IGFuZCBwcmVwYXJl
IGEgbmV3IHNlcmllcy4gU29tZSBvZiB5b3VyIHN1Z2dlc3Rpb24gd2FzIGFscmVhZHkKaW50ZWdy
YXRlZC4gSSB3YXMgd29uZHJpbmcgdG8ga2VlcApteSBudW1iZXIgb2Ygcm91bmQgc2hvcnQuIEV2
ZXJ5IHRpbWUgSSBoYXZlIGEgcGF0Y2ggc2VyaWVzIGEgbmVlZCB0bwpyZS1ydW4gYWxsIGZ1bGwg
dGVzdCBhbmQgcmVncmVzc2lvbiB0ZXN0LgpBcmUgeW91IG9rIHdpdGggaXQ/IG9yIHlvdSBwcmVm
ZXIgdG8gc2VlbiBtb3JlIHJldmlzaW9uPwoKTWljaGFlbAoKPiBUaG9tYXMKPiAtLQo+IFRob21h
cyBQZXRhenpvbmksIGNvLW93bmVyIGFuZCBDRU8sIEJvb3RsaW4KPiBFbWJlZGRlZCBMaW51eCBh
bmQgS2VybmVsIGVuZ2luZWVyaW5nIGFuZCB0cmFpbmluZwo+IGh0dHBzOi8vYm9vdGxpbi5jb20K
CgoKLS0gCk1pY2hhZWwgTmF6emFyZW5vIFRyaW1hcmNoaQpDby1Gb3VuZGVyICYgQ2hpZWYgRXhl
Y3V0aXZlIE9mZmljZXIKTS4gKzM5IDM0NyA5MTMgMjE3MAptaWNoYWVsQGFtYXJ1bGFzb2x1dGlv
bnMuY29tCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KCkFtYXJ1bGEgU29sdXRp
b25zIEJWCkpvb3AgR2Vlc2lua3dlZyAxMjUsIDExMTQgQUIsIEFtc3RlcmRhbSwgTkwKVC4gKzMx
ICgwKTg1IDExMSA5MTcyCmluZm9AYW1hcnVsYXNvbHV0aW9ucy5jb20Kd3d3LmFtYXJ1bGFzb2x1
dGlvbnMuY29tCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9s
aXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
