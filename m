Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E837606A32D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 11:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kJWDqMyM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3A8E940668;
	Mon,  7 Dec 2026 11:46:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bWEnVEEXgeHW; Mon,  7 Dec 2026 11:46:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4A2E84066E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796643998;
	b=WfSP+Xb2resLWuNHiibVfbkFgV8oO7ojGFq4U2thTJ4zj6gZt/MLDWE8RsVOzq7hoLaD
	 FzCpcTuqNLxCa/y3toCvRlP2nwZW0a+qlciGXjh+qyz54noTJxQeFOsNzN6acBmP0w8UO
	 L8WyeIhmko/9+fkgWjPBSlmTCY7NILTwMa4d7piINPfdcsvQEGb1foXAVg+g5vA85on5G
	 D1KxPiD0ErxqNxYL+5r4BcEM1anoqgL6xSCUoLAGQdcVxltvm1XqiqZT/9//a5l6qaeNy
	 Mqu+2NFuy8k1GYJ2FLco6CJnqe2zwR/y7DMl9k4dPzRMoGdSOjNwaqEHj1hJzM25Skg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796643998;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=Ut4KA6JoD3pML1VciMEPWXEYTYY65mUGZ4xHyFZjx7I=;
	b=cEWfjyqdwd7GA+sZ9BP8VDAUQ87ZA1ChanSTteZ+5FdjKgKigabYFoy/G+oCk75nwHgj
	 FtgsZfnYBv4AKXXg9fBA6UZRCjPJoSI0TqTtxS0SgWn7nzWwbZahjtd9Kuudv4tuwEViB
	 iutg/4C5zB5hhSClhjICRJeprEh4MtKzcKFC+aQ23Mik/RKE+EVJJd8Gk44A+axdgZRoG
	 J91PJ09pgCC/76fgOrsmaKm+dwASq9tJ0z8LhnqlKnbLMYmGYUELkiAKqXtiAx6bJq6P7
	 vcOcr9vok45wXgqhrrzAVdjN+iSffBlJDjUxd3YV6GegHQN3dORwZzCIg4KZpfs7B0g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796643998;
	bh=Ut4KA6JoD3pML1VciMEPWXEYTYY65mUGZ4xHyFZjx7I=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kJWDqMyMvtVUMmJrLCsDeTresfQ3WBKPIaUgsFXwsxPLN8L3zAySmmLka6qJA/IlK
	 h27tVRx9MbNp88vXoHjrHyNJcM/9uZBVjVZ25RD7V5p+lNATn2Cu9xR/tD+0SGzoo0
	 IXLE7hVSIkGiBAMn0ck8iVjAyXldPrBo1bW0Z5AO+TfLnYuBIwgig0sqPrJXsu555S
	 BwjOdz+vnBHLtOIM7AuB2jx07pmHr6hziur9TeXQbl7C72U8j16uSPz8667nFROM78
	 xurfhNVy99Mive0IYhkh+nsDRdxRXvm/1VE5WT7VBLmwRIUHyLUiyWU6sFAd1ajkr4
	 zZIT6H7PVC97w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4A2E84066E;
	Mon,  7 Dec 2026 11:46:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6375736A
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 11:46:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 548D240098
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 11:46:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3aQXzHpKj2cd for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 11:46:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 45B3740085
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 45B3740085
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 11:46:31 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796643989; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:p+j1alR5cnsCA6JiYoZOmaKL6s6r
 GtsKQHCQ7nne8kVAgqI+jftPtBlLNl3BsRYcdI7pljC5PqQNU8EsLeJe8jm+jmqhZyEHyNGXLhZ
 Nm+oZIIScMFNEDvd/Q/KElBexgtU5BTm3jEEdHw6hPwMQtBWigGtSB9uYGG+oVx6Va2PQ2POary
 x3+xe3jmlQJb3cy36rUU6/z9NtJZ1iyVvCDIPug3iP1tcGyadWQzBBJ/T6DJFCBx2AEYFcjknHB
 rhKquAiLpWfHbflEXiGxPPDJ5XbZA9xa7RdHzfJ9Oev4EQPZna4hSM6iB3s33Qwzb0qt74rtx/H
 LYuxV+Zbyhtp6Q==;
Message-Instance: m=1; h=sha256: HsWk7h92n38x1GhxKBErX9uvkyGW6Q78ma1B71JP3lI=:
 Lmvo7W1/z5H3AtSH1UbUDCJXT8IlaYIwVaY/Kpyj1LM=, sha512:
 +tU9AfnUKqJJvpP6k0HN/koivTV/I5hyQF6rVG5S0Qrhw1XbAt/cczUEKMMqOCgdeUn1hfc3iN8/Qqe30HATOg==:
 BOg5u6x/FiJiroOJxcfQlVcWI+uVIzqXjsUbzxo61XicqE3uBlOvPXnbQcOZU9R3BEyYZU6/P2kFWT5LAcWrSw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MTAFb-1y1qpy2O4d-00Z13V; Mon, 07
 Dec 2026 12:46:25 +0100
Message-ID: <2d6ccea1-c827-4870-ac85-7580788ba92c@gmx.de>
Date: Mon, 7 Dec 2026 12:46:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Peter Korsgaard <peter@korsgaard.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>, linux-amarula@amarulasolutions.com
References: <20261126192612.1598984-1-dario.binacchi@amarulasolutions.com>
 <8733smirz0.fsf@dell.be.48ers.dk>
 <72837f10-3399-4e96-9ac9-f428b4b7cf0d@gmx.de>
 <87y0aeh1gm.fsf@dell.be.48ers.dk>
 <e0d08786-2e55-429e-b881-af0e2d381bdb@gmx.de>
 <871p835n7l.fsf@dell.be.48ers.dk>
 <8c28ff45-3232-468d-b318-835dd00fef8d@gmx.de>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <8c28ff45-3232-468d-b318-835dd00fef8d@gmx.de>
X-Provags-ID: V03:K1:iV1U3gdIT9rfjfydE3HJcw47mCtpaVaq40oknIWH6JHEIZonOk9
 4eNF0BHRUSIi7l6vzgTDLWGhOIdKXKkjzAm5psGaZYnPk/w1/xOm3tmi8NC7RaMj9aPt8kA
 yuLAEXIcd5aNscORatjac3k3Jx5abbxMBNTjlw+lpE8DcD/XvI4NBS+bgraKwv8+8O0J4PD
 ok7Pz/OTYD2dV5hptwHxQ==
UI-OutboundReport: notjunk:1;M01:P0:OOJ1B9AxnCQ=;OPhvJeiYG39h8WYcie9XD6ReEqm
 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
 7Cq6bL4/Ucz0SsA
Subject: Re: [Buildroot] [PATCH v2] package/eudev: S10udevd: wait for udevd
 before triggering events
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gMDIuMTIuMjYgdW0gMTI6MDMgc2NocmllYiBGaW9uYSBLbHV0ZToKPiBBbSAyOS4xMS4yNiB1
bSAyMjo0MiBzY2hyaWViIFBldGVyIEtvcnNnYWFyZDoKPj4+Pj4+PiAiRmlvbmEiID09IEZpb25h
IEtsdXRlIDxmaW9uYS5rbHV0ZUBnbXguZGU+IHdyaXRlczoKPj4KPj4gSGksCj4+Cj4+IMKgID4+
IFRydWUuIElzIHRoZXJlIGFueSB1c2VzIGZvciBoYXZpbmcgbW9yZSB0aGFuIDEgdWRldmQgb24g
YSBzeXN0ZW0/Cj4+Cj4+IMKgID4gSSBjYW4ndCB0aGluayBvZiBvbmUsIG1heWJlIGlmIHNvbWVv
bmUgaXMgZG9pbmcgc29tZXRoaW5nIHJlYWxseSAKPj4gd2VpcmQKPj4gwqAgPiB3aXRoIGNvbnRh
aW5lcnMuCj4+Cj4+IMKgID4gQXJlIHlvdSBzdWdnZXN0aW5nIGluIHRoYXQgY2FzZSB3ZSBzaG91
bGQgcnVuIHVkZXZkIHdpdGhvdXQgYSBQSUQKPj4gwqAgPiBmaWxlPyBJIHdvdWxkbid0IGxpa2Ug
bG9zaW5nIHRoYXQgdHJhY2tpbmcsIGJ1dCBhbHNvIEkgZG9uJ3Qga25vdyBpZgo+PiDCoCA+IGl0
J2Qgc29sdmUgdGhlIHByb2JsZW0gKHRoYXQgaXMsIHdoZXRoZXIgdGhlIHN0YXJ0aW5nIHByb2Nl
c3Mgb25seQo+PiDCoCA+IGV4aXRzIG9uY2UgdGhlIGZvcmtlZCBvbmUgaXMgcmVhZHkpLgo+Pgo+
PiBXZWxsLCB0aGF0IGlzIHdoYXQgd2UgaGFkIGJlZm9yZSB5b3UgcmV3b3JrZWQgdGhlIHNjcmlw
dCBpbiBjb21taXQKPj4gNDEyNThhODE5NCwgbm8/Cj4+Cj4+IFNvIG1heWJlIHRoZSByZXdvcmsg
dG8gdXNlIHN0YXJ0LXN0b3AtZGFlbW9uIHdhc24ndCB3b3J0aCB0aGUgZXh0cmEKPj4gY29tcGxl
eGl0eSBhZnRlciBhbGw/Cj4gSSBkaXNhZ3JlZSwgYmVpbmcgYWJsZSB0byByZWxpYWJseSB0cmFj
ayBpZiB0aGUgc2VydmljZSBpcyBydW5uaW5nIGFuZCAKPiB3aXRoIHdoaWNoIFBJRCBpcyBpbXBv
cnRhbnQsIHNlZSB0aGUgbWFueSBzY3JpcHRzIHdpdGggcmVzdGFydCBpc3N1ZXMuIAo+IFRoZXJl
IG1heSBiZSBvdGhlciB3YXlzIHRvIGRvIHRoYXQgKHNheSwgY2dyb3VwcyksIGJ1dCBJIGRvdWJ0
IHRoZXknZCAKPiBhZGQgbGVzcyBjb21wbGV4aXR5IHRvIHRoZSBpbml0IHNjcmlwdC4gRm9yIEJ1
c3lib3ggaW5pdCB0aGUgcHJvYmUgaXMgYSAKPiByZWFzb25hYmxlIHNvbHV0aW9uLiBPZiBjb3Vy
c2UsIGV1ZGV2IHdyaXRpbmcgaXRzIG93biBQSUQgZmlsZSB3b3VsZCBiZSAKPiBiZXR0ZXIuCkkn
dmUgbG9va2VkIGF0IHRoZSBldWRldiBjb2RlLCBmb3JrIGRvZXMgaGFwcGVuIGFmdGVyIHRoZSBj
b250cm9sIHNvY2tldCAKaXMgcmVhZHksIHNvIEkndmUgY3JlYXRlZCBhIFBSIGZvciBldWRldiB0
byBsZXQgaXQgd3JpdGUgYSBQSUQgZmlsZSAKYWZ0ZXIgZm9ya2luZy4gSWYgaXQncyBhY2NlcHRl
ZCB3ZSBjYW4gc2ltcGxpZnkgdGhlIHNjcmlwdC4KaHR0cHM6Ly9naXRodWIuY29tL2V1ZGV2LXBy
b2plY3QvZXVkZXYvcHVsbC8zMTAKCkJlc3QgcmVnYXJkcywKRmlvbmEKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QK
YnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxt
YW4vbGlzdGluZm8vYnVpbGRyb290Cg==
