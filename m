Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D348606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 12:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RW4pqitR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lRIhrGhu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0AC8F607FE;
	Thu, 31 Dec 2026 12:33:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b3hpnj1VZcgs; Thu, 31 Dec 2026 12:33:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 24FF260762
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798720433;
	b=DlCPRBFiHezF5mLGg8FLtvnu7oWBJdXlLXtsXssbkVKqQThiyF5IlxG7exUGFlFBWU9Y
	 puVERBD2jo+tCWZAKPP6EQkxR/f+caavIPpR8yPG9OsIlpNmklYCyCaEZu9bePwFuHlk0
	 J5ANDl4UG4kFyYz/hGvviEBsE7RvdXjCLtcoNLSvpPzQSdPDPbS1XN4t46sa1c4jJJZyH
	 NzjzTU6YTCmZWlf6tAVqbdeQ6L14MlYiWIOE9JZk9AtReNF+CjKAUlcaINYU3wGfZz/zD
	 LaRTniButWCSuei/cPkgJrJKu+/fshnYw2PntO9/V7eCqHTlWaCYbvN02cIe9SHa3mQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798720433;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=sUaVTbcPSDh07FyEy6E9XhEew5gTV2knXC/XHknotIw=;
	b=pgNJHkcvxHFKp7y2q44NG3vslT3YvZd6idjv2u4FmfRT9eSBHLoGbXof6t6LOUJQ+EeU
	 K8WRgFUcHltT9QEBti9c+8dbr33QqRrj5BKe6fXrxp+VvmZ5n10tH+3FARVWXvWjKRHbR
	 3WNRUWt1C4bajgKixTP/eTOq3f+ocvl/qWvyR9IrYp5HnnZuCxzXa1qOwUrmVRuZGxtYF
	 uNW0K90gKqqJtJwSFj2i5AYre1fqr64Tg6tGzxihPcWHVvryvy/qFufXDuKFLb+Szb5YY
	 HSg7JUKlgi1fMD1Ct72UI1/kFDjt6rY0oPgAeish209YsiZXu91x33DZT6eykCetP+A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798720433;
	bh=sUaVTbcPSDh07FyEy6E9XhEew5gTV2knXC/XHknotIw=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RW4pqitRwcPjYMwTkxFtv6v/l2Oy0pHKCw9rDMO+vfwTeNq+Qg3p5U5I4qz0kmMIs
	 RcTe5P0AGqk/ytcf0vnatR9tDq0mr5cLj1nPcTlkz/4GB6tlAqcvxMMoZWBSQNsHXX
	 T7ORzhLPVkkXU95DA3x5ufb4FAbwS7J0fcw95ln+Z3KpGKcr5D6rLPgdENGusulqqh
	 hzrSs0lC6nKF8eeh0kk/LoAL0UKCR59+OJm2tT/1ESXRPd1kWIHw2jRGtOD40kszfz
	 Jk1GANSvk+dcG7E6JHAxFRIgNptOhG0HrnL71qQHd+ehp5FdYnyvk1QFyMXZTj4Rj+
	 5/k6o/GmDQaIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 24FF260762;
	Thu, 31 Dec 2026 12:33:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E90B62F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:33:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DAB5D80BA6
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:33:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HdDIhSdn5TSt for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 12:33:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E90DC80B0C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132e; helo=mail-dy1-x132e.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=lRIhrGhu
Received: from mail-dy1-x132e.google.com (mail-dy1-x132e.google.com
 [IPv6:2607:f8b0:4864:20::132e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E90DC80B0C
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:33:50 +0000 (UTC)
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so18848687eec.0
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 04:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798720430; x=1799325230;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RJIHtouZzTSv7MjaNrhu1tMvq4vO5fT5T6AYhWjhL5g=;
 b=lRIhrGhuVUMLz08NBWtTfoFJ2avMJmO5FfosDR58A/NRUYqadV1Q9dZnxbd1nA/Kxf
 fa9B0PiKK1cwVBACXP3P9zQJN/y4187YJ4Es3+rQpuVRDY3Ee9GJMzU9jx5B73KoSRzl
 5Cg5f0etcnSldjcpva4C5RvjKox1xJQYgIAjg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798720430; x=1799325230;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RJIHtouZzTSv7MjaNrhu1tMvq4vO5fT5T6AYhWjhL5g=;
 b=TdVkI9UnadZrSj4PmqvoI5LqDKSboHxWHudebq1f89i2OOLX2oo+eBqu410zok47pE
 49bZDr/b68SoZBcVP6BT0EooQ5rLfQddg3Yg9r5SIUMgWnc+REP3sqpjITv+iY88EG6C
 x2KEFjva6PfA4QGt48uvfLPUlhqQs9NC+prOWxlNLkxNPja9O/IsrO2p4Wu/LeB3rHq5
 9ot4KbLp9HGxPKu8M9JxsbpQfJihO0V247YI0gO6F3xHWgl/DOmjFy2yhMXyBPZ5QeI+
 6c/fddpGvecuRXRQhf3PiPCwUkOqQYHk5Yl0l3RaalqSas6DzAF+/epDuDklRKYMVnp5
 96sg==
X-Gm-Message-State: AB4q+uE4ctbbNIRyAlzEGcL03CpBEzSJdQ7vr9VM3gtlUyg4VWTp9eeV
 wxolit1EpImPcX1QnoWYn5yHpZgjuki2znrh7w/VjM3tUgN03JfVZ4bSW1Kh/EUJYGZCqWiai/b
 oT2dxAIisfk07hKIE4FRqzeuW91tZfiX+bHMYopvf2Q==
X-Gm-Gg: AZFdTZeyKvD3twGORZNfqWKwbsJ64c5+hCC7NatWFm5gQOr6qD0aalGyzVN6d4/zvnM
 Qq14BNnIW6N+h1CfDqTVm1WP9EOWhv8WuIAljlU0bBeK9dSZg9rvZynIu8hJVkeJQB+gWYwFwo3
 1jM5FdGfOTf1SGW58jxXRNwTXIl7UU1VVAIOxF9l1WXg/zyeZwGx9uwjeTuQcrJPiYuNGKbSMqs
 6e0eRY8hjWduZi/zgGoCG7P3AHPPAmVJzwLB0DwFY02nhaDxBUvTpSndaiVot63qezgHzhlh1Mq
 i++bkmor56QzAPzfplf/NjP14sDRtun84ttYKac7ZeSa/N9k/cQ6PeZU0VSyXpjM/3WYpvnXcVo
 DDWrLXScv0r46SMcNVSMJsBv3b36U2VKcQYJUt5r1BOp3fnzTs1sQMFrrcWSs/npoFxIs/nlZOj
 PRRGFEb8PzW+iLgQ==
X-Received: by 2002:a05:7300:6da2:b0:38d:d54:5ce2 with SMTP id
 5a478bee46e88-38d0d545f4bmr36606788eec.21.1798720429504; Thu, 31 Dec 2026
 04:33:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-3-michael@amarulasolutions.com>
 <azZHYL8jFj170ueH@windsurf>
In-Reply-To: <azZHYL8jFj170ueH@windsurf>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Thu, 31 Dec 2026 13:33:38 +0100
X-Gm-Features: Aa3M54pMGFquWoc7zQR2gb1XpT1lCLE8bTkuwceXvnCUXLJz6kdfoF2oA6viuHw
Message-ID: <CAOf5uw=C4Se-_aeg+ydsEov2ji+ABLsJAHsS3sHgU57qci11JQ@mail.gmail.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVGhvbWFzCgpPbiBUaHUsIERlYyAzMSwgMjAyNiBhdCAxOjIy4oCvUE0gVGhvbWFzIFBldGF6
em9uaQo8dGhvbWFzLnBldGF6em9uaUBib290bGluLmNvbT4gd3JvdGU6Cj4KPiBIZWxsbywKPgo+
IE9uIFdlZCwgRGVjIDMwLCAyMDI2IGF0IDAxOjQ4OjAwUE0gKzAxMDAsIE1pY2hhZWwgVHJpbWFy
Y2hpIHdyb3RlOgo+ID4gQWRkIGNvbXB1dGUtaGFzaC5zaCwgd2hpY2ggY29tcHV0ZXMgYSBjYW5v
bmljYWwgU0hBMjU2IHNpZ25hdHVyZSBmb3IgYQo+ID4gcGFja2FnZSBmcm9tIGl0cyByZWNpcGUs
IHBhdGNoZXMsIGV4dHJhIHJlZmVyZW5jZWQgZmlsZXMsIGEgdGFyZ2V0ZWQgc2V0Cj4gPiBvZiBC
dWlsZHJvb3QgY29uZmlndXJhdGlvbiB2YWx1ZXMsIHNvdXJjZSB0YXJiYWxsIG9yIG92ZXJyaWRl
IHRyZWUsIGFuZAo+ID4gdGhlIGV4YWN0IHNpZ25hdHVyZXMgb2YgYWxsIHJlY3Vyc2l2ZSBkZXBl
bmRlbmNpZXMuCj4gPgo+ID4gVGhlIGhhc2ggaW5wdXRzIHVzZSBsb2dpY2FsIHBhdGhzIGFuZCBj
b250ZW50IGNoZWNrc3VtcyBvbmx5LCBzbyB0aGUgc2FtZQo+ID4gaW5wdXRzIHByb2R1Y2UgdGhl
IHNhbWUgc2lnbmF0dXJlIGFjcm9zcyBvdXRwdXQgZGlyZWN0b3JpZXMgYW5kIGJ1aWxkCj4gPiBt
YWNoaW5lcy4gRGVwZW5kZW5jeSBzaWduYXR1cmVzIGFyZSByZWFkIGZyb20gYSBwZXItYnVpbGQg
c3RhdGUgZGlyZWN0b3J5Cj4gPiBhbmQgbWlzc2luZyBkZXBlbmRlbmNpZXMgYXJlIHRyZWF0ZWQg
YXMgYW4gZXJyb3IuCj4gPgo+ID4gQXNzaXN0ZWQtQnk6IExMTQo+ID4gU2lnbmVkLW9mZi1ieTog
TWljaGFlbCBUcmltYXJjaGkgPG1pY2hhZWxAYW1hcnVsYXNvbHV0aW9ucy5jb20+Cj4KPiBJJ3Zl
IGNvbnRpbnVlZCB0aGlua2luZyBhYm91dCB3aGV0aGVyIHRoaXMgaGFzaCBjYWxjdWxhdGlvbiBs
b2dpYwo+IHByb3Blcmx5IGNhcHR1cmVzIHRoZSByaWdodCBjaGFuZ2VzLgo+Cj4gV2hlbiB5b3Ug
aGF2ZSBzb21ldGhpbmcgbGlrZSB0aGlzIChmcm9tIHB5dGhvbi1weXNpZGU2KToKPgo+IGlmZXEg
KCQoQlIyX1BBQ0tBR0VfUVQ2U1ZHKSx5KQo+IFBZVEhPTl9QWVNJREU2X0RFUEVOREVOQ0lFUyAr
PSBxdDZzdmcKPiBQWVRIT05fUFlTSURFNl9NT0RVTEVTICs9IFwKPiAgICAgICAgIFN2ZyBcCj4g
ICAgICAgICAkKGlmICQoQlIyX1BBQ0tBR0VfUVQ2QkFTRV9XSURHRVRTKSxTdmdXaWRnZXRzKQo+
IGVuZGlmCj4KPiBJZiB5b3UgY2hhbmdlIHRoZSB2YWx1ZSBvZiBCUjJfUEFDS0FHRV9RVDZTVkcs
IHRoZSBoYXNoIG9mCj4gcHl0aG9uLXB5c2lkZTYgd2lsbCBjaGFuZ2UgYmVjYXVzZSB0aGUgdmFs
dWUgb2YKPiBQWVRIT05fUFlTSURFNl9ERVBFTkRFTkNJRVMgd2lsbCBoYXZlIGNoYW5nZWQsIGFu
ZCB5b3UgYWNjb3VudCBmb3IgdGhlCj4gZGVwZW5kZW5jaWVzIGluIHlvdXIgaGFzaCBjYWxjdWxh
dGlvbi4KPgo+IEhvd2V2ZXIsIGlmIHlvdSB0YWtlOgo+Cj4gaWZlcSAoJChCUjJfUEFDS0FHRV9H
SE9TVFNDUklQVCkseSkKPiBDVVBTX0ZJTFRFUlNfQ09ORl9PUFRTICs9IC0tZW5hYmxlLWdob3N0
c2NyaXB0Cj4gZWxzZQo+IENVUFNfRklMVEVSU19DT05GX09QVFMgKz0gLS1kaXNhYmxlLWdob3N0
c2NyaXB0Cj4gZW5kaWYKPgo+IGZyb20gY3Vwcy1maWx0ZXIubWsgKGdob3N0c2NyaXB0IGlzIGEg
cnVudGltZSBkZXBlbmRlbmN5LCBzbyBpdCdzIG5vdAo+IGFkZGVkIHRvIENVUFNfRklMVEVSU19E
RVBFTkRFTkNJRVMpLCB3aG8gd2lsbCB5b3VyIGhhc2ggY2FsY3VsYXRpb24KPiBub3RpY2UgdGhh
dCB3aGVuIHlvdSBjaGFuZ2UgdGhlIHZhbHVlIG9mIEJSMl9QQUNLQUdFX0dIT1NUU0NSSVBULCB5
b3UKPiBuZWVkIHRvIHJlYnVpbGQgY3Vwcy1maWx0ZXJzPyBJbmRlZWQsIGNoYW5naW5nIHRoZSB2
YWx1ZSBvZgo+IEJSMl9QQUNLQUdFX0dIT1NUU0NSSVBUIGRvZXMgTk9UIGNoYW5nZSBDVVBTX0ZJ
TFRFUlNfREVQRU5ERU5DSUVTLgo+Cj4gVGhlIG9ubHkgd2F5IHRvIGZpZ3VyZSB0aGlzIG91dCAo
SSBiZWxpZXZlKSBpcyB0byBoYXNoIHRoZSBzZXF1ZW5jZSBvZgo+IGNvbW1hbmRzIHRoYXQgdGFr
ZSBwbGFjZSBhdCBjb25maWd1cmUgdGltZSwgYnVpbGQgdGltZSwgaW5zdGFsbCB0aW1lLgo+Cj4g
QW0gSSBtaXNzaW5nIHNvbWV0aGluZz8KPgoKWWVzIHlvdSBhcmUgY29ycmVjdCwgaXQgaXMgd3Jv
bmcsIEknbSBjcmVhdGUgYSB0ZXN0IGFuZCBmaXggaXQKCk1pY2hhZWwKCj4gQmVzdCByZWdhcmRz
LAo+Cj4gVGhvbWFzCj4gLS0KPiBUaG9tYXMgUGV0YXp6b25pLCBjby1vd25lciBhbmQgQ0VPLCBC
b290bGluCj4gRW1iZWRkZWQgTGludXggYW5kIEtlcm5lbCBlbmdpbmVlcmluZyBhbmQgdHJhaW5p
bmcKPiBodHRwczovL2Jvb3RsaW4uY29tCgoKCi0tIApNaWNoYWVsIE5henphcmVubyBUcmltYXJj
aGkKQ28tRm91bmRlciAmIENoaWVmIEV4ZWN1dGl2ZSBPZmZpY2VyCk0uICszOSAzNDcgOTEzIDIx
NzAKbWljaGFlbEBhbWFydWxhc29sdXRpb25zLmNvbQpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCgpBbWFydWxhIFNvbHV0aW9ucyBCVgpKb29wIEdlZXNpbmt3ZWcgMTI1LCAxMTE0
IEFCLCBBbXN0ZXJkYW0sIE5MClQuICszMSAoMCk4NSAxMTEgOTE3MgppbmZvQGFtYXJ1bGFzb2x1
dGlvbnMuY29tCnd3dy5hbWFydWxhc29sdXRpb25zLmNvbQpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9v
dEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2J1aWxkcm9vdAo=
