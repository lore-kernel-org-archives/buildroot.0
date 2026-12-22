Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06B6606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 19:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=muIFBQ6E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=T2UrRC8L
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 64BD560B08;
	Tue, 22 Dec 2026 19:01:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gVkXdJtHQsWE; Tue, 22 Dec 2026 19:01:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9D5C060816
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797966077;
	b=XxYWkvLrC4cuDPkeYH0rrF/sKZYV1QzhhCI2vG/tMMZpmJvcwkzfTUUMajAb57tGoHnx
	 FaiIN4LTgKwvzBW+AUBgYUR4BkO/tZgW+57/MuY7Pm9012nEvbUiKXS6482X/QOWDEExC
	 XCNaA/bHyU/TiSiRzgOlldAJ25yHAtDdnUNtGuyJdx7qzYxH5IrbleJvzNWlVwY1pTtFc
	 WC5ot2c8SYrfoOJSVeJGxdnfHCkUqyu1iDlSHsLVzAyX4nLwI56nicmIynWWi/iBp7//b
	 L8vlh1RNBmYmzIPVicAOOROWyxPt/pvmxREFUKQMtAhGs7iRQUyt5OLbKJ9DtVZ0N8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797966077;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=bGEHk5jzocPzlbtkl7KtFWP0nt2L8dXl8C/reBTe7dc=;
	b=A2GspZ1Xl2tlfbc4mV4SOBG8YII8WfNiXc+CTTbmpYL7Bh+FV1l/WJq9HkYZNjpUhg4S
	 WK+ALBJXpzhU6sh5HAGW0jijbpOmjwAp7LAzHgg1/BfQqteVz98mJfnYmXeNK65BZsvUq
	 bfj5PqQCFe04hSbICIeVnOf5mNi0Qfu/w7/RB+Ehi8llbfUgxeUfccenIwcmfMPgH2tmU
	 N4SqU5GSh5cKiCGH9VqQY7J8Q0uzb4jW5RdE2aJn2QhVE5kqGwTZPcyta7+d/GQZrb42x
	 eeQbnjhrr3xp0n2IO4JX0c0jJHBL3txw2uNq6eO7lJ21dqcA8YwnivZ/9ZAdqaQpmmg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797966077;
	bh=bGEHk5jzocPzlbtkl7KtFWP0nt2L8dXl8C/reBTe7dc=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=muIFBQ6EMpfZKG6rFTa45S7IHZ43sfDsR8p7TrTN9RdNOadaawELoyUD1uyRTsbaY
	 DfkGerrow+czD35bBmnYGxLjAonQAohSScVdgq5Liwi9y9gtptcOQOfzokrrwoQeJS
	 0NsFpyy5FYESsegliZO/Lb8uGx1arGB8ygem6GuggEzfCYevBE6ySFvoVcWRjn0iCy
	 lN4sCSoEoi/QFaTekrmcQWhSBMTeP14EPKRVAJW9Kz9l+WRgcpkyN2ZNB3y7iCNSer
	 0ZHD9rtvEt68rSEgHUcboqrCdtdOqM0+y4FWvymTpCMyHxX34szObKSKBgfmnAYbF6
	 V8BmPGScTYqVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9D5C060816;
	Tue, 22 Dec 2026 19:01:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CEAD73B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 19:01:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B4529401E0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 19:01:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XkftyRcUYX-d for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 19:01:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 90F3140198
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=T2UrRC8L
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 90F3140198
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 19:01:11 +0000 (UTC)
Received: from [192.168.1.17] ([87.2.175.133]) by Aruba SMTP with ESMTPSA
 id g56ixQqLQW4Wdg56ixeX7v; Tue, 22 Dec 2026 20:01:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797966069; bh=HcQNwDQY1Dpg8SaTDR9t3BOO6CKOGJw8IpUV5ONArOw=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=T2UrRC8LWaD6zOvR/dnLTamvr9tC/7EflR9NZeuhatikDJ5yxfe+L2c0UqZlNSM0Y
 fmNas1wNAFL2NOl2kqcF6rUA2ZMYasDdfCtzXh2KmJnrDhlmFlskQYx92IWpR04R4F
 UWwl83cnEaEtDWM/7rSgWFKlvY7kDxYIJf1cm2SCWMUZG0m7On95slYrqm2uxIHjWw
 vDsn7qc0YhT8SSU0lMTZSrqGbg+kcg5hs/xwG9pMyLVH8AU0W8gNSwdHyVqPFc/V8m
 q/qAc0uAEZD4ATRG2/xjX5FcVpmHdEyHkg41i3uwL1vyvH895BBYjtrOH5+4XWqm6g
 xxSaeGr6E9tuA==
Message-ID: <5482f465-5807-4b83-b0ca-b340f79ac231@benettiengineering.com>
Date: Tue, 22 Dec 2026 20:01:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Janne Heikkinen <janne.m.heikkinen@gmail.com>
Cc: buildroot@buildroot.org
References: <20261222112648.51769-1-janne.m.heikkinen@gmail.com>
 <179796083024.785364.8010967747370298705@benettiengineering.com>
 <CAMEJZcEmuTWOqnhaqm1YQ_uyDzds4iT9ksqfLqcAxAKvra9grg@mail.gmail.com>
 <1c637968-4509-4a29-b070-7c31fdc522ea@benettiengineering.com>
 <CAMEJZcEm4XXLVx3eHG61CALZmWqkUR5xNQB+DBbnaWXQW3qiiw@mail.gmail.com>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <CAMEJZcEm4XXLVx3eHG61CALZmWqkUR5xNQB+DBbnaWXQW3qiiw@mail.gmail.com>
X-CMAE-Envelope: MS4xfM7ee3EF6ks0QGr2NPBLXFi32rXllhFao12LLgKfTMQEFPt6mui9sH+UXjE4mf9XYVFaZT9i/uwQPX6VqefVfbQigktUgHySf4VbnIfKpktYOTSfd3Mp
 esGY2p6J58vlcsNlnX5EA99LHuz8TEI72AhmrUcoq/xQ36P870RKVzY3lNh2f23+oyKVpNQXgMs+H4e71pb1Fj+rYEuyAWf9i9jcgVJ061h8dA5k8H0l3RxA
 hoYVeg6dWXw5B/tNZj/eKQ==
Subject: Re: [Buildroot] [PATCH 1/1] Add ne10 fork which is maintaned for
 Buildroot
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMjIvMjYgNzo1NiBQTSwgSmFubmUgSGVpa2tpbmVuIHdyb3RlOgo+IE9uIFR1ZSwgRGVj
IDIyLCAyMDI2IGF0IDg6NDTigK9QTSBHaXVsaW8gQmVuZXR0aQo+IDxnaXVsaW8uYmVuZXR0aUBi
ZW5ldHRpZW5naW5lZXJpbmcuY29tPiB3cm90ZToKPiAKPj4+IEkgaGF2ZSB0byBsb29rIGludG8g
dGhpcyBtb3JlIGNhcmVmdWxseSBsYXRlci4gTkUxMF9CVUlMRF9VTklUX1RFU1Q9T04KPj4+IGJ1
aWxkcyBhY3R1YWwKPj4+IHVuaXQgdGVzdCBhcHBsaWNhdGlvbnMgd2hpY2ggYXJlIG5vdCBhZGRl
ZCBhdXRvbWF0aWNhbGx5IHRvIHN0YWdpbmcgYW5kCj4+PiB0YXJnZXQuCj4+Cj4+IERvIHdlIG5l
ZWQgdGhvc2UgdGVzdCBhcHBsaWNhdGlvbnM/IFRoaXMgd2FzIG5vdCBjbGVhciB0byBtZS4KPiAK
PiBUaG9zZSB1bml0IHRlc3RzIGFyZSBvbmx5IG5lZWRlZCB3aGVuIG1ha2luZyBtb2RpZmljYXRp
b25zIGludG8gYWN0dWFsCj4gbmVvbiBjb2RlLiBJIGNvcGllZAo+IHRoZW0gaW50byB0ZXp1a2Ff
Zncgb3ZlcmxheSBkaXJlY3RvcnkgbWFudWFsbHkgdG8gYmUgYWJsZSB0byBydW4gdGhlbQo+IHdp
dGggcmVhbCBoYXJkd2FyZS4KCllvdSBjb3VsZCBidWlsZCBhbmQgY29weSB0aGVtIGF1dG9tYXRp
Y2FsbHkgd2l0aCBwYWNrYWdlIG9ubHkgaWYgb3B0aW9uCkJSMl9FTkFCTEVfUlVOVElNRV9ERUJV
RyBpcyBzZXQsIGNoZWNrIHBhY2thZ2UgbXBkLCB3aGF0IGFib3V0IHRoYXQ/CgpHaXVsaW8KCj4g
QlIsCj4gCj4gSmFubmUgSGVpa2tpbmVuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJv
b3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxk
cm9vdAo=
