Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAEF606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 17:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ovGO070U;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=BjTqrGRd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 729F560600;
	Sat, 26 Dec 2026 17:14:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pXdJ6uCmUY4K; Sat, 26 Dec 2026 17:14:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0197C605E7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798305280;
	b=VZ/m16xVWscNcfkpHGbiqBmaN/9BJ9wqiPQWsEDWFzQasfBjin0N5X3XBmyLIui1IuyG
	 QgxBOzj2c29lBlJDiee/4RloTZHS7uosAPZ7MNUS2OIMBTspnmpXtrfm5Jl3e6Vs2zU1x
	 AaijQuJhZqLAzv1lxr8dERFYFFxffoF+Sla3GXBaMarcWeCBTUjt7+VeVzM0i41HqP4cm
	 heEr+VmduGcBFE+lP6uX3zxeHYTPLMjv292OTbf9McOvJQXoXAMbBppQrUPz/q9MWDPFF
	 4nHnYp/reYhp8RzabLRa7ET9UJcHxWQmPXIG0fLNp66YIj67yICqTOoP9kt6uroLEhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798305280;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=V6QwEMbg04Jw40iUpSZELV/6TkntkzJhegcH4Sq6W7g=;
	b=FcMZkjwY6BHbHerJdZD5jWzZ4jvA0RoSP7FXl76CXWYDv+P9u2o625xVvudrYEFc9rxT
	 jU38fdBPx9t/AeKM/BM8ebt12cWcLL7m0mTpMcvwShk89mliaC7CYwfGOVxgvKB+H4yUs
	 PzwGYiusZ1sSM0ldVQlEHqgUL8z1fut0yv+fejLL0rD7ju+19jGAhh44LDiQSY6CTVTVS
	 Nsk6clApEzoIVpwSe+KApnb0GRlQzoD6f6uXJoJl7ZWsVnj81/1Riq1kxJRid/0HnqPpw
	 vC1847Q2KVxexhYlXdBsVE8qggrxYXCAOM25Rq6uERJW/Sq6AyhO/6FPgoy2ocxykdA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=BjTqrGRd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798305280;
	bh=V6QwEMbg04Jw40iUpSZELV/6TkntkzJhegcH4Sq6W7g=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ovGO070ULCnb1oMtHlmbsdl76s+XTrhGsJx7gyyza8cp69WwBe1m97W1nsugDYWyj
	 0z9nm1nVIYTd4B8Vri5knAI9gE72U74qsXOEjP2VtxOmRx1sV3ttAB/1H2upZuCnTN
	 twnJYvzJFOF1/vEJSWdeaH2TMVRUo0uA2Qgyb0QIbxMNcxL8RSPG11lga5sI5VyYNZ
	 Rc0ul4rSKsywV8HC04OQnO50GToufmx9cokY8sJy3xob96PiJipmpajM99IkYYyYwC
	 XO86JcUy/bI1TJxuvZVbQY3QLOVoYIUBjTtQy+JYSqYBunVMHAFO9kuXsyN3fKQM0z
	 H/gU3Mn279I+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0197C605E7;
	Sat, 26 Dec 2026 17:14:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CB0EF266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:14:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AE2F7605E7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:14:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 57kbRzaarY0e for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 17:14:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 83156605D0
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132e; helo=mail-dy1-x132e.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=BjTqrGRd
Received: from mail-dy1-x132e.google.com (mail-dy1-x132e.google.com
 [IPv6:2607:f8b0:4864:20::132e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 83156605D0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:14:36 +0000 (UTC)
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso6954169eec.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798305276; x=1798910076;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+NIQNBRrObfU0ekiOeIIrIiL1VagbLOvzmLN6gUdNys=;
 b=BjTqrGRdzvh8Cueh/Ze6CtLHG0VnzD+GI0cTJ4ahLaqmvQQnYfnsqJu2vc2LrZJt8E
 aqoPPYz2+tvXGlrATuelZXiDeTQ+9uPv1WTFb5iqNoMjBM5xaUUefQQBS1lYBjgm6BUX
 xT//ACtIjekhDmt3mO5fCN4pkSDyTtzXUeXos=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798305276; x=1798910076;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+NIQNBRrObfU0ekiOeIIrIiL1VagbLOvzmLN6gUdNys=;
 b=gs/PyV0IzK1y7ORW/qGr9Z9WD2ytt2yBd+zQBJ/F2mcNhVCHj0xkaniBqDHG1AxvS9
 KnjwRdsaAxCF325LW70wLwrz7Bbt/ILy6jh9CkH8oQtq04wxoQDvSTp7q/WvHoi4dcf8
 0QBwtVV3Ze0mQpnBmuy0qoBAMf4/S4qBTg+ofUveXVVP+CZ5bKiZMaooFL+uKEerQmlw
 vzTcX9uTBKqsjnpdnQP0ZX0GLlYFmR8R7KV94B1ENLwcPvMW/3pGYJjgN0w3PXmNuVqV
 0TJqAcNkJEtIaGWrHRmLwM1b2YjwtzCbLMwBQ308U8elYophjzFfEtJCufQEZ71Wm2hp
 mxpg==
X-Gm-Message-State: AB4q+uEr0zbnMEHi9N5/criROpvMOdRS31fw1B7nYgRc8gveamsWAOag
 i4weBmudTqmthFNHQAkYB9cbZ7DbCFknfaur0j/6R9UsiyS/aS6RzTv3wBhNJaNmCJpNn/QcZ31
 65SHXnCZrUxOYa+3hV8obk6guCcm2zjg62DLHw6QR5w==
X-Gm-Gg: AZFdTZfBSG5YVLJTTUCuVHywMiTJIPoZTJCH6A5X3tKCnAuQw0Ie+9p660BGqligjtw
 SXDpez3cBxLjanCqtbuizApV+aoYKkvbCU/lvt3VagGF9KHiXX8IuQ0AGokhr86YfOIJ8SbDcrz
 MM+x87M+CBH3BfE1lwrMc8uzpGtn/Tk+XXeRmKiQ7WiHFpavX0TTIO0NxzUxgq5cw3e4Rp7yLgp
 4Kiv22IKY++4aacpV+/jvMLSvaiH0qTsl0Fz6xvGA29Bfz+w89wfx6uhZUb9CQYkeUkrFeSG0GU
 aMIpG6OTOTF83CMWNOKdl6eTI3RBxVqu5lHfBgwxLq6KzTakLbIf42wcK790XAERbnpEBZcaBu0
 Jqu4uAHFSjG0294tdIMLjy2eguqZvJXdZnLZRSNSCS5mM9LsdQhqt3YrESZBMObGe8rOL4/7MGT
 9vAXlXHvH+Iqydzpu11LIqBmjF74+SxczYjqg=
X-Received: by 2002:a05:7300:818d:b0:369:5583:bf4c with SMTP id
 5a478bee46e88-38b278fca2fmr25528576eec.28.1798305275730; Sat, 26 Dec 2026
 09:14:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
 <20261225173408.3993363-18-michael@amarulasolutions.com>
 <179830004961.3125045.5414544357379334088@benettiengineering.com>
In-Reply-To: <179830004961.3125045.5414544357379334088@benettiengineering.com>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Sat, 26 Dec 2026 18:14:24 +0100
X-Gm-Features: Aa3M54oubd0f9xi6SjM0A1VNqtCc9SckgCYrbQkl7QfrjdORJgnNN7-TjUMY3LM
Message-ID: <CAOf5uwnQcPPf9GRg1uMFgf7w3BFBA_QQeuGBpzRSA3-v=LX6_A@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 thomas.petazzoni@bootlin.com
Subject: Re: [Buildroot] [PATCH 17/22] sstate-cache: normalize package file
 modes in signatures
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2l1bGlvCgpPbiBTYXQsIERlYyAyNiwgMjAyNiBhdCA0OjQ34oCvUE0gR2l1bGlvIEJlbmV0
dGkKPGdpdWxpby5iZW5ldHRpQGJlbmV0dGllbmdpbmVlcmluZy5jb20+IHdyb3RlOgo+Cj4gSGkg
TWljaGFlbCwKPgo+ID4gKyAgICBjYXNlICIkezE6IC0xfSIgaW4KPgo+IFRoaXMgdGVzdHMgdGhl
IGV4ZWN1dGUgYml0IGZvciBvdGhlcnMuIEkgY2hhbmdlZCBvbmx5IGF1eC5zaCdzIG1vZGUKPiBp
biBhIHBhY2thZ2UgZGlyZWN0b3J5LiBUaGUgc3VibWl0dGVkIHNjcmlwdCBnYXZlIDA2NDQsIDA3
MDAgYW5kCj4gMDc1MCB0aGUgc2FtZSBzaWduYXR1cmUsIHdoaWxlIDA3NTUgZ2F2ZSBhIGRpZmZl
cmVudCBvbmUuCj4KPiBUaGF0IGNhbiByZXVzZSBhbiBlbnRyeSBhZnRlciB0aGUgb3duZXIgaGFz
IG1hZGUgdGhlIHNjcmlwdAo+IGV4ZWN1dGFibGUuIElmIHRoZSBpbnRlbnQgaXMgdG8gZm9sbG93
IEdpdCdzIG93bmVyLWV4ZWN1dGUgYml0LAo+IHRoaXMgY2hhbmdlIGZpeGVzIGJvdGggY2FzZXMg
aGVyZS4gMDY0NCBhbmQgMDY2NCBzdGlsbCBtYXRjaCwgYW5kCj4gMDcwMCBhbmQgMDc1MCBub3cg
bWF0Y2ggMDc1NS4gSSByYW4gdGhlIHVuaXQgc3VpdGUgd2l0aCB0aGUgZXh0cmEKPiBjaGVja3Mg
YmVsb3cuIE92ZXJsYXlGUyB3YXMgc2tpcHBlZCBpbiB0aGUgQ0kgY29udGFpbmVyLgo+Cj4gLS0t
IGEvc3VwcG9ydC9zY3JpcHRzL2NvbXB1dGUtaGFzaC5zaAo+ICsrKyBiL3N1cHBvcnQvc2NyaXB0
cy9jb21wdXRlLWhhc2guc2gKPiBAQCAtMTU5LDggKzE1OSw4IEBACj4gIH0KPgo+ICBub3JtYWxp
emVkX21vZGUoKSB7Cj4gLSAgICBjYXNlICIkezE6IC0xfSIgaW4KPiAtICAgICAgICAxfDN8NXw3
KSBwcmludGYgJzc1NVxuJyA7Owo+ICsgICAgY2FzZSAiJCgoICg4IyQxID4+IDYpICYgMSApKSIg
aW4KPiArICAgICAgICAxKSBwcmludGYgJzc1NVxuJyA7Owo+ICAgICAgICAgICopIHByaW50ZiAn
NjQ0XG4nIDs7Cj4gICAgICBlc2FjCj4gIH0KPiAtLS0gYS9zdXBwb3J0L3NjcmlwdHMvc3N0YXRl
LWNhY2hlLXRlc3Quc2gKPiArKysgYi9zdXBwb3J0L3NjcmlwdHMvc3N0YXRlLWNhY2hlLXRlc3Qu
c2gKPiBAQCAtMzc4LDYgKzM3OCwxMiBAQAo+ICAgICAgaF9uZXc9JChydW5fZXh0X2hhc2ggIiR0
cmVlX2EiICIkdG1wL291dC1tb2RlMiIpCj4gICAgICBhc3NlcnRfZXEgIiRoX21vZGUxIiAiJGhf
bmV3IiBcCj4gICAgICAgICAgIm5vbi1leGVjdXRhYmxlIHBlcm1pc3Npb24gc3ByZWFkIG11c3Qg
bm90IGFmZmVjdCBoYXNoIgo+ICsgICAgY2htb2QgNzUwICIkdHJlZV9hL3BhY2thZ2UvZGVtby9h
dXguc2giCj4gKyAgICBoX25ldz0kKHJ1bl9leHRfaGFzaCAiJHRyZWVfYSIgIiR0bXAvb3V0LW1v
ZGUzIikKPiArICAgIGFzc2VydF9lcSAiJGhfYSIgIiRoX25ldyIgIm93bmVyLWV4ZWN1dGFibGUg
bW9kZSBtdXN0IG1hdGNoIDc1NSIKPiArICAgIGNobW9kIDcwMCAiJHRyZWVfYS9wYWNrYWdlL2Rl
bW8vYXV4LnNoIgo+ICsgICAgaF9uZXc9JChydW5fZXh0X2hhc2ggIiR0cmVlX2EiICIkdG1wL291
dC1tb2RlNCIpCj4gKyAgICBhc3NlcnRfZXEgIiRoX2EiICIkaF9uZXciICJwcml2YXRlIGV4ZWN1
dGFibGUgbXVzdCBtYXRjaCA3NTUiCj4gICAgICBjaG1vZCA3NTUgIiR0cmVlX2EvcGFja2FnZS9k
ZW1vL2F1eC5zaCIKPgo+ICAgICAgbWtkaXIgIiR0cmVlX2EvcGFja2FnZS9kZW1vL25ldy1lbXB0
eS1kaXIiCj4KCkkgZm9sZGVkIHRoaXMgc3VnZ2VzdGlvbiBpbiB0aGUgc2VyaWVzCgpNaWNoYWVs
Cgo+IFRoYW5rcywKPiBHaXVsaW8KCgoKLS0gCk1pY2hhZWwgTmF6emFyZW5vIFRyaW1hcmNoaQpD
by1Gb3VuZGVyICYgQ2hpZWYgRXhlY3V0aXZlIE9mZmljZXIKTS4gKzM5IDM0NyA5MTMgMjE3MApt
aWNoYWVsQGFtYXJ1bGFzb2x1dGlvbnMuY29tCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KCkFtYXJ1bGEgU29sdXRpb25zIEJWCkpvb3AgR2Vlc2lua3dlZyAxMjUsIDExMTQgQUIs
IEFtc3RlcmRhbSwgTkwKVC4gKzMxICgwKTg1IDExMSA5MTcyCmluZm9AYW1hcnVsYXNvbHV0aW9u
cy5jb20Kd3d3LmFtYXJ1bGFzb2x1dGlvbnMuY29tCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1
aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8v
YnVpbGRyb290Cg==
