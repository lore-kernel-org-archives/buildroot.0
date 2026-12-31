Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3F7606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 19:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RFoxSouw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BA44E607D4;
	Thu, 31 Dec 2026 19:37:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UCuC4CfL_gaS; Thu, 31 Dec 2026 19:37:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 71E896071F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798745855;
	b=a7Jb0ZFGGp2Wqn16k8W+tBZoacacBisMSAUiXhABIX0/BPO5ZMc6zceunOGJJqqPmm7L
	 rLmDTOKZRlbL5XG2ZNWNNIDBotCXVM61z7lhYoDkk/OP6tT9zkuURdPqNHZ6fdpZPz2DB
	 qI0CSbhvfejuPgtmxq07A5yeeUvz3TKGoQ1ZccOfQN+82ieXaOul4SASxuvhzZI01sok6
	 L1QpuQ4e0Uwz+ZXZX+0Wb7T5rGeI8HwZ4XdRAZTRx2NBpd0bn3tC6jygXzYqiKw6YtTZi
	 7ryTKIYnay7Ag3nF0ZrOVyQfJwOt8I/4dkFLbEFBYQJH3jjNwBEO5wfuqoRPj/G2w4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798745855;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:Date:X-Gm-Features:Message-ID:To:
	 Cc:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tH00MU0go9ki3GZJVqmdhGCAU1+4vjT5TpPEAaYA8fI=;
	b=hPgEDCO55xAX89R9h28coIj3ITyf3ZxF1d09X7gEWyyJZXpSVEtyYSP4zfMKa7Z8eJNh
	 uAAKbxU4PGehwOINpwIOauz+ZTbarK6Jm4EwE0zY/nnBAaOYU1mrYDW2CaAYNruPWHey7
	 oEfiMbjE+6VWb9bjk4vUk8jV4/GvZUGBJAsieoy5RJuj8RtDVwNY8mihTXOLQrU8uGtRf
	 DqWvLuixtK/9gYGblMD+LmpOn/zDh5yeLsM715ZVyU+on2jONnyXmE0wN/2vbJVaWGcre
	 rtncMlvF3ToNCnL4fUK6rLxl83HaBrPGTNpiRRJPKDX2he5etJT2XsogUIVwur5zCyw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798745855;
	bh=tH00MU0go9ki3GZJVqmdhGCAU1+4vjT5TpPEAaYA8fI=;
	h=References:In-Reply-To:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=RFoxSouwBLeeCKMLSYXzRGDuDl1SHmj2uDPHdBGGOfgRPd63rO0plAap5GK8wQHEg
	 7xWfTpcTzPIzAZoyPCTXbx38SyKq8WxFmWliZYP2Oc44fRyZSsxiPtrW5t00RAbLxE
	 kI6DF9KC+e20FOGU32no4F8oTLy4lHmKeGGj3jZ4hlGBUpbvx8dEWeGMs7nj5kVRkF
	 aPdUxNVoZ8Y4udLd9mzh1RHD0W2jbdZ1Gwf4oQPN/p41RkOU/jT+Wh3vTi5V9WQKR/
	 432qSgA481RWpra6IqArE3BbpX9g2awNoBkaBmW75BNiLO09megmhPLFCshU/HRrzx
	 uJUYeYysgIVVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 71E896071F;
	Thu, 31 Dec 2026 19:37:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A6A46448
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 19:37:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8BF7A4029F
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 19:37:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zIR03uZloHYN for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 19:37:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 72D484024C
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 72D484024C
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 19:37:33 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c59a3761303so1267215566b.3
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:37:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798745851; x=1799350651;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o4ZQ2toY15dg7uOVX/3ak8y1o0I7JkMHhUbAtbje38Y=;
 b=e948RB+xg9Dja1io8gI0RX8NeORWy3zC4ycpGAOUeF2icO/dZS/jV7M+VBx5A84vNq
 Oov6XSjt/6/U1bfx6wX22Sy82O+6lrTxpprl8ioRR8lworMbw4w9IDDYcyJm9kDsj7Dr
 ueFgvd0YxgcaG8mv0b6TWN+e+xEqo9J6xeIDFDoCjUVDicUByzzybZ36gX9KA8JWwiPT
 GjOO9YMR6wBtTqmTR6MATCZsy5nJjWCqgnSOCO8U9WE0yoB7kDHOaRhAzDC8993yVGAv
 sbTSzzWez69iWdM1epLHLEVD3Rz5KSv3JUlO/KNsRbQHFQycej7cmb+LtGDQ2b37HG7i
 bvgw==
X-Gm-Message-State: AB4q+uERQXAtaYNLjSOnlbO459ey/+pCcFgiqIro27pWN+/EIkMbnWib
 wEkipklGvPFRbCcQfAGTwCn72G2sqwP70rtmyQp5XNhg5GTI3YKEi+0VFVsM/Afzzd7KEHjBhU4
 yLe6iMNkNlA1nJGUJST+U8y1YTSJyUkbqvsvg
X-Gm-Gg: AZFdTZeU7chmwmZ6JvuvMjnUuOeGRKs8xYbN7q+l2X6kipLHGB9d5fx0iaYgu5MxSc0
 di8HvuZQ7KI2plVQV/SXiBGUofFIOz8lbGBHSK8k7JFkDY9ib6pVajOcj9eClXiiL1+tHY7KUdL
 0C5WcgfemKtQIRLRsxLS5NrrPGNPCfiM6BpauKzQSgzZ+ZV9gPdmZclm+deQoPRjT5dgEy9Dml9
 cE8XSQ56opS/TND+DpclxZpjheHRsPxZvIKh5d6Uh+oxENIgDWCUwMHuXSJYqXcbyxNfN+rpo7m
 sf8PUGgImTFjwTCtda2FWlbmb8vsN7D0PXTLFWVxCn5ggTDbJbwEYxn41nItCJ6i0Q+EIAClAB8
 ejAbco5qvnvVe+P61EchwwLw3zLkV7LBifsy+pZ+GWK0572712a9g+ifymac=
X-Received: by 2002:a17:907:9605:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c59ea82da53mr1679248366b.43.1798745851125; Thu, 31 Dec 2026
 11:37:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261231134901.247217-1-thomas.petazzoni@bootlin.com>
In-Reply-To: <20261231134901.247217-1-thomas.petazzoni@bootlin.com>
Date: Thu, 31 Dec 2026 20:38:28 +0100
X-Gm-Features: Aa3M54qjg1T6DllUIecmcXbZIRkqGN1HI5XySz7aHYVh_HyCSyjaEGHXMg4Fcjs
Message-ID: <CAGm1_kuz4h45zZLdJCpc8AZe-WsvjBAak35GNbuq18+E18yo9g@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH] package/python-automat: fix build without
 host-python-wheel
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVGhvbWFzLAoKT24gVGh1LCBEZWMgMzEsIDIwMjYgYXQgMjo0OeKAr1BNIFRob21hcyBQZXRh
enpvbmkKPHRob21hcy5wZXRhenpvbmlAYm9vdGxpbi5jb20+IHdyb3RlOgo+Cj4gcHl0aG9uLWF1
dG9tYXQgbGlzdHMgd2hlZWwgaW4gdGhlIGJ1aWxkIHJlcXVpcmVtZW50cyBvZiBpdHMKPiBweXBy
b2plY3QudG9tbCwgc28gdGhlIGJ1aWxkIGZhaWxzIHdoZW4gaG9zdC1weXRob24td2hlZWwgaXMg
bm90Cj4gaW5zdGFsbGVkOgo+Cj4gICBFUlJPUiBVbm1ldCBkZXBlbmRlbmNpZXMgKGNoZWNrZWQg
YWdhaW5zdCAuLi4vaG9zdC9iaW4vcHl0aG9uMyk6Cj4gICAgICAgICAgIHdoZWVsPj0wLjI5LjAK
PiAgICAgICAgICAgICAgICAgICB3YW50ZWQ6ID49MC4yOS4wCj4gICAgICAgICAgICAgICAgICAg
Zm91bmQ6IG5vdCBpbnN0YWxsZWQKPgo+IEl0IHdvcmtlZCB1bnRpbCBjb21taXQgMTNiMjQyZmRh
Zjc3ICgicGFja2FnZS9weXRob24tc2V0dXB0b29sczogcmVtb3ZlCj4gb2Jzb2xldGUgd2hlZWwg
ZGVwZW5kZW5jeSIpLCBiZWNhdXNlIGhvc3QtcHl0aG9uLXNldHVwdG9vbHMgaW5zdGFsbGVkCj4g
aG9zdC1weXRob24td2hlZWwuCj4KPiBzZXR1cHRvb2xzIGRvZXMgbm90IG5lZWQgd2hlZWwgc2lu
Y2UgdmVyc2lvbiA3MC4xLiBTbyBhZGQgYSBwYXRjaCB0aGF0Cj4gZHJvcHMgaXQgZnJvbSB0aGUg
cmVxdWlyZW1lbnRzLCBsaWtlIGZvciB0aGUgb3RoZXIgcGFja2FnZXMuCj4KPiBGaXhlczogaHR0
cHM6Ly9hdXRvYnVpbGQuYnVpbGRyb290Lm9yZy9yZXN1bHRzL2VkN2I2MTYzZDVkZTFlOTg5MTlj
ZDNjYTcxYWM5ZjBmNGVkNjI2NGQvCj4gRml4ZXM6IDEzYjI0MmZkYWY3NzdmYjg1ZmMzYmYxMGVl
NzcwMDc4MTY5NTQ3MDUgKCJwYWNrYWdlL3B5dGhvbi1zZXR1cHRvb2xzOiByZW1vdmUgb2Jzb2xl
dGUgd2hlZWwgZGVwZW5kZW5jeSIpCj4gU2lnbmVkLW9mZi1ieTogVGhvbWFzIFBldGF6em9uaSA8
dGhvbWFzLnBldGF6em9uaUBib290bGluLmNvbT4KPiAtLS0KPiAgLi4ub3Atd2hlZWwtZnJvbS10
aGUtYnVpbGQtcmVxdWlyZW1lbnRzLnBhdGNoIHwgMzcgKysrKysrKysrKysrKysrKysrKwo+ICAx
IGZpbGUgY2hhbmdlZCwgMzcgaW5zZXJ0aW9ucygrKQo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgcGFj
a2FnZS9weXRob24tYXV0b21hdC8wMDAxLXB5cHJvamVjdC50b21sLWRyb3Atd2hlZWwtZnJvbS10
aGUtYnVpbGQtcmVxdWlyZW1lbnRzLnBhdGNoCj4KPiBkaWZmIC0tZ2l0IGEvcGFja2FnZS9weXRo
b24tYXV0b21hdC8wMDAxLXB5cHJvamVjdC50b21sLWRyb3Atd2hlZWwtZnJvbS10aGUtYnVpbGQt
cmVxdWlyZW1lbnRzLnBhdGNoIGIvcGFja2FnZS9weXRob24tYXV0b21hdC8wMDAxLXB5cHJvamVj
dC50b21sLWRyb3Atd2hlZWwtZnJvbS10aGUtYnVpbGQtcmVxdWlyZW1lbnRzLnBhdGNoCj4gbmV3
IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAwLi40OTdhYWM0MTU4Cj4gLS0tIC9k
ZXYvbnVsbAo+ICsrKyBiL3BhY2thZ2UvcHl0aG9uLWF1dG9tYXQvMDAwMS1weXByb2plY3QudG9t
bC1kcm9wLXdoZWVsLWZyb20tdGhlLWJ1aWxkLXJlcXVpcmVtZW50cy5wYXRjaAo+IEBAIC0wLDAg
KzEsMzcgQEAKPiArRnJvbSAwZWQ3NmU1MDgxODMzYzVlOTE4MTU3M2VkOTdjZDUxYzBlNDY2MTYw
IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQo+ICtGcm9tOiBUaG9tYXMgUGV0YXp6b25pIDx0aG9t
YXMucGV0YXp6b25pQGJvb3RsaW4uY29tPgo+ICtEYXRlOiBUaHUsIDMxIERlYyAyMDI2IDEzOjQw
OjAwICswMTAwCj4gK1N1YmplY3Q6IFtQQVRDSF0gcHlwcm9qZWN0LnRvbWw6IGRyb3Agd2hlZWwg
ZnJvbSB0aGUgYnVpbGQgcmVxdWlyZW1lbnRzCj4gKwo+ICtzZXR1cHRvb2xzIGhhcyBiZWVuIGFi
bGUgdG8gYnVpbGQgd2hlZWxzIHdpdGhvdXQgdGhlIHNlcGFyYXRlIHdoZWVsCj4gK3BhY2thZ2Ug
c2luY2UgdmVyc2lvbiA3MC4xLCBhbmQgb2xkZXIgdmVyc2lvbnMgcmVxdWVzdCB3aGVlbCB0aGVt
c2VsdmVzCj4gK3ZpYSBnZXRfcmVxdWlyZXNfZm9yX2J1aWxkX3doZWVsKCkuIExpc3RpbmcgaXQg
b25seSBhZGRzIGEgYnVpbGQKPiArZGVwZW5kZW5jeSwgd2hpY2ggYnJlYWtzIGJ1aWxkcyB3aXRo
b3V0IGJ1aWxkIGlzb2xhdGlvbiBpbiBlbnZpcm9ubWVudHMKPiArdGhhdCBkbyBub3QgcHJvdmlk
ZSBpdCwgc3VjaCBhcyBCdWlsZHJvb3Q6Cj4gKwo+ICsgIEVSUk9SIFVubWV0IGRlcGVuZGVuY2ll
cyAoY2hlY2tlZCBhZ2FpbnN0IC4uLi9ob3N0L2Jpbi9weXRob24zKToKPiArICAgICAgICAgIHdo
ZWVsPj0wLjI5LjAKPiArICAgICAgICAgICAgICAgICAgd2FudGVkOiA+PTAuMjkuMAo+ICsgICAg
ICAgICAgICAgICAgICBmb3VuZDogbm90IGluc3RhbGxlZAo+ICsKPiArVXBzdHJlYW06IGh0dHBz
Oi8vZ2l0aHViLmNvbS9nbHlwaC9hdXRvbWF0L3B1bGwvMTg5CgpJIHdhcyB3b3JraW5nIG9uIHRo
aXMgYnV0IGRpZG4ndCBoYXZlIGVub3VnaCB0aW1lIHRvIHJlYWN0aXZhdGUgbXkKY2xvc2VkIFBS
IFsxXS4gQ2FuIHlvdSBhZGQgdGhlIGxpbmsgdG8gdGhpcyBpc3N1ZSBbMl0gaW4geW91ciBQUi4g
SGF2ZQp5b3UgY2hlY2tlZCBhbGwgdGhlIGl0ZW1zIGluIHRoZSAiQ29udHJpYnV0b3IgQ2hlY2ts
aXN0Ij8KClsxXSBodHRwczovL2dpdGh1Yi5jb20vZ2x5cGgvYXV0b21hdC9wdWxsLzE4NgpbMl0g
aHR0cHM6Ly9naXRodWIuY29tL2dseXBoL2F1dG9tYXQvaXNzdWVzLzE4NwoKQ2hlZXJzLApZZWdv
cgoKPiArU2lnbmVkLW9mZi1ieTogVGhvbWFzIFBldGF6em9uaSA8dGhvbWFzLnBldGF6em9uaUBi
b290bGluLmNvbT4KPiArLS0tCj4gKyBweXByb2plY3QudG9tbCB8IDEgLQo+ICsgMSBmaWxlIGNo
YW5nZWQsIDEgZGVsZXRpb24oLSkKPiArCj4gK2RpZmYgLS1naXQgYS9weXByb2plY3QudG9tbCBi
L3B5cHJvamVjdC50b21sCj4gK2luZGV4IDkwYTAzZmYuLmM5MGUxYzkgMTAwNjQ0Cj4gKy0tLSBh
L3B5cHJvamVjdC50b21sCj4gKysrKyBiL3B5cHJvamVjdC50b21sCj4gK0BAIC0xLDcgKzEsNiBA
QAo+ICsgW2J1aWxkLXN5c3RlbV0KPiArIHJlcXVpcmVzID0gWwo+ICsgICAic2V0dXB0b29scyA+
PSAzNS4wLjIiLAo+ICstICAid2hlZWwgPj0gMC4yOS4wIiwKPiArICAgInNldHVwdG9vbHMtc2Nt
IiwKPiArICAgImhhdGNoLXZjcyIsCj4gKyBdCj4gKy0tCj4gKzIuOTguMAo+ICsKPiAtLQo+IDIu
OTguMAo+Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1
aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0
cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
