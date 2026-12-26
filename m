Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20D3606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gTvW7kR2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kfeB4rHH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7522580E61;
	Sat, 26 Dec 2026 15:47:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1hclKDGhtS2Y; Sat, 26 Dec 2026 15:47:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B297180DE1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300032;
	b=f6u+8EZ+F4r7zzaYx2Rlwpg085+f+Q00/SbIZ4U2KKe3LMu4++JBwfk87kNeKW9fvwQ5
	 Kk7AgqWMwu0e6WfP7mC/rnWffqk3pYvxzsnK+B96OsQCD7XD+znb87dYLk0p+G+Ufb3/O
	 gClG4i1l1IA8AydYtLQnZEiKvhKAFx1BpnvJie/e7i0Tl6t7rKQ4DH30yTIeeJemVSaUn
	 z0Id3EXUzZApsNgI7WFa+KdZjO3d8a5vWENsNgwapQJsif7XBA9Ni52/iqwG1H8O/LsYK
	 9kITk+Q8DxyJMybmbT0eQyY5pVksTMv7wDwGsPBuct1cfcygXMfwqwEpIr/wYun5giQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Lq6D0916Nxc9aYGwN0j2BxgQ9r157VT0lQtC43odh98=;
	b=AcdvR1JU1whaWr7SSgEunIry8wVgZ6SVG8XW3vIW7AM9kaI3IzRIZXlSOtfNcaodUYUf
	 +Jm+ssooF1TEgZ/qYmM0qGkN0iFLt7tdWxePEt2rRdE5znFudYLW1JwzD4Hp0w3cxUJ6A
	 ukjacrU967ePQeP/I6rhQIcCglRrwO8bKLvvwQPfj1ZphyBvtqz2syebf2EeOx/bz+Dcj
	 l/JKYnCVu1uxY82PIWGbfG6ok1B3qSRuc4891sl2M5nnAOK2f8UZTTZOZbwBhoO+U6mwo
	 Yxy6ycNfsboq5WmqOi6/t4iid3u1NWU0tm9JOObhqyJqR47Q0/+BF3E+kEWjoJ8b2NA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kfeB4rHH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300032;
	bh=Lq6D0916Nxc9aYGwN0j2BxgQ9r157VT0lQtC43odh98=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gTvW7kR2R2SwKBHGlBF7ESLYRqxDdzzDheyTUL+YtvjIevN4+08qLQS1C+5ZmSenE
	 1d/3gYR+rKbta+J3u9EUlFaS83hKzDGO/6JgAA3Zi7KIcZYEPJTj2B1LSvrw9/HT0k
	 U1IhTMD9JepcHpXKd178+b/iRcb3v/m1bwDUpo2CpTdHDm8shx6tGZThrSSvki1tOU
	 ZhclsfEo3qOHI1ZeH6lv0m5xFbbnYwipC3BOz6kSv/M5mLqbScthmJ3EbBGIv3ogDo
	 uB7iMNsamqSc5EOBCUfmaJVdLkVS7S6n6o5GTJPzpTXKK/zvOCCaux+rOt90tlWvqG
	 vMRPaGGQYzkFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B297180DE1;
	Sat, 26 Dec 2026 15:47:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1431675
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EE8FC80E4A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PSh7Dm9cJGqF for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:47:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B3E488089D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=kfeB4rHH
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B3E488089D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:07 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTz6x8DS2ct6mhTz9xIaAj; Sat, 26 Dec 2026 16:47:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300027; bh=fr2lYhrM4Tc7trWNLy3H95U/G8WqM1DUhP1RHU3T9kE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=kfeB4rHHWUAwIkwObJ++kcCdvW67zgateLuEp4ak1jABrjjAlxq1YoUq0Zm9vGZBR
 bu0YsrcMg+5gQpTJaMtbtYcBpjqKy/Ixsni9+S/h0gb1LYt9a60qnITEYy1MIhG9IZ
 ZCvK0JwKQrlUi1+HCiS3VxWmnqrj5wQoC0uidHtPq/lKVspBwMJlyYcBfzyXSwKWku
 RbCf7DwXGG0bfpSQuR6kwHDWgpdWHjHq1aWhn/G5HQb/4AforoG/NOpXo4TQlgJXNX
 Icmrzh0ZN0SyPTOPw42uF+IO6BKDk1N0MZeREAA01rHOnWg4+xKv/Z+n3apLSE6suI
 FJbmmNjNzlsrg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, ju.o@free.fr, thomas.petazzoni@bootlin.com,
 james.hilliard1@gmail.com, fiona.klute@gmx.de
In-Reply-To: <20261119095629.1990220-6-angelo.compagnucci@gmail.com>
References: <20261031143617.445438-1-angelo.compagnucci@gmail.com>
 <20261119095629.1990220-1-angelo.compagnucci@gmail.com>
 <20261119095629.1990220-6-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 16:47:07 +0100
Message-ID: <179830002727.3125045.15855102994673069847@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKcuRdvPUebTK0/Hta4ilfQ5xwJrOXDxU0LpLL6lE0lehxjl+KiLJQgp7q/hJCNz48VbjkplxTkJ0EQ+F/mFbt1hhHmYYw4te+8ItBhmtKlp8MhKUiBZ
 Fu9/uQWY+c1YwJeXRIdrvV0Z4URcjabb5sftouda/QVUATYsfRXVHS3tm2BW2A0/g7ECWtLi8kU6CvY8sgh6Kwb4fM+Coa89XpeoMDfP4cFlvaOjvtIpVxz9
 AQy4xGzvqsrkR8HBC23Tf0XUbEVMjxBe9A738Dr2gntr61qlxQ7yXnSm4F9IYpjFzbLHIZf5MVii9p7sK6VT3oL0bPFQTo2s5Z6OfcFvaOS4Twy57Yrz3vzO
 e1xuUVg4gXjemPzE/AFnMMilDmnQ6yytcZVsi7DPtzqpzFhcaXr9lCoYFnKb9cPZ5SvFNVgD
Subject: Re: [Buildroot] [PATCH v3 6/6] support/testing: add python-web2py
 runtime test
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW5nZWxvLAoKPiArICAgICAgICBvdXRwdXQsIF8gPSBzZWxmLmVtdWxhdG9yLnJ1bihjbWQs
IHRpbWVvdXQ9c2VsZi50aW1lb3V0KQoKVGVzdFB5dGhvblB5M1dlYjJweSBwYXNzZWQgaGVyZSwg
YnV0IHRoZSBjb3JyZWN0LXBhc3N3b3JkIHJlcXVlc3QgZW5kZWQKd2l0aCDigJx3Z2V0OiB0b28g
bWFueSByZWRpcmVjdGlvbnPigJ0gYW5kIGV4aXQgc3RhdHVzIDEuIEkgc2F3IGEgMzAzIHRvCi9h
ZG1pbi9kZWZhdWx0L3NpdGUsIHRoZW4gYW5vdGhlciAzMDMgYmFjayB0byB0aGUgbG9naW4gcGFn
ZSwKcmVwZWF0ZWRseS4gVGhlIHdyb25nIHBhc3N3b3JkIHJldHVybmVkIDIwMC4KCkZvciB0aGUg
cGFzc3dvcmQgY2hlY2ssIGNvdWxkIHdlIG1ha2UgYSBzaW5nbGUgUE9TVCB3aXRoIFB5dGhvbuKA
mXMKaHR0cC5jbGllbnQgYW5kIGFzc2VydCB0aGUgZmlyc3Qgc3RhdHVzIGFuZCBMb2NhdGlvbj8g
VGhhdCB3b3VsZCBhbHNvCmZhaWwgb24gYSBjb25uZWN0aW9uIGVycm9yLiBUbyBjaGVjayBhIGNv
bXBsZXRlIGxvZ2luIHdlJ2QgbmVlZCB0byBjYXJyeQp0aGUgc2Vzc2lvbiBjb29raWUgb24gdGhl
IG5leHQgcmVxdWVzdC4KClRoYW5rcywKR2l1bGlvCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1
aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8v
YnVpbGRyb290Cg==
