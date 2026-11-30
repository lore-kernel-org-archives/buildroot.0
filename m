Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C8D606A333
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 12:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZTrELwmv;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Q4WeqI/6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DACFF40681;
	Mon, 30 Nov 2026 12:18:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p8QQkbgxgur7; Mon, 30 Nov 2026 12:18:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 58AB24062C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796041091;
	b=UhYOiAIMg5ZdhUjB283LQd5sRJtcLDsv/h02JgQA1vSYBI4jmz6HU4cmuyedJhO7OntD
	 468htR0uxXO64RkiAhstR+YBCQoXL28ZgRMC01fHTySH0At/fU+W+YlxgAiPHO9zuf0KJ
	 hYjhUA2sMpBABfQo8t2kT4990bUyHNPEqwLtDix0licG0OdpxAeCFwEQNhxMa0SrC6jeB
	 qlktgi+PGJLT6BwhXliTcXDK96cPlQwtZWBzCo8GQm1oo6uNmyXaRsk7rjC7380PDalrZ
	 vqI1BQRWkD67q808hLjjHWN1Z2tdlQV8Sl83N1HcFu/vPhP8bYP157Uqb1fhAwr8w1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796041091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=NtHczrFKqG0+BCMBeLxdKY/M7tTvj/nFzLgH4s5TjQ4=;
	b=mjSeocMOyaFduMLbN0bHY8sQkq7JItik0CI8KrbPMy8oFAWnJ+a1XWgBE6ZvY2eb+T3u
	 XDBh2PAWRcIWaPKd3kiLe5oxaIP9F53zIWALDjlhdduYjembnv45j3llxczeYYJ5v1CZ/
	 Gz8uJg/OzaVyhfj040EkxTtohh/tXDIzKvobFcnxC/0x1EEV2r5xjtxpDmzCRk/BQ1GU8
	 iQcqd7k8SHH6O3PHOV7xrWaAh2VE1PwYZVFIxwpPdZa/A4ag67zcpHLDW3KnWOQXDHZOE
	 BwT5lKfL+BBlruE3aiLBhRYYoIVL5Jt68F3rIkWB/5kbthwJgKvH/jVV+8nUFK/StVw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796041091;
	bh=NtHczrFKqG0+BCMBeLxdKY/M7tTvj/nFzLgH4s5TjQ4=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZTrELwmv1Ue7MMjBkbMEBdZiX4ZR1TfdsdUqEItKNln7d09K/RP9v1wBp+JUhqruj
	 9OfevU1L/hCfc2Z92JenjliRYVV2WebIPQA/6YVh7OtLs7KZWgcA82E+UvPpSWlwjr
	 BnXSS+un3VYEIkH8c+zqZVSQ6L1Sfi0FF0xwMkw46DZ+UhmJdwhxJ6LelTd1r5XfRZ
	 OOLuX1ofnf5yJx0133TqWyN9RPpKAKgbqJILd5IINevh/OpV2N4puYzjaXmLk0NaVD
	 p1QFxcJhcO+wMhgYK6BL2FzYZXn5AmYjJUDMV+Le0pA3HgxxNZoIcMUO5tpjz3wAt3
	 w9yog3SB7k7jg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 58AB24062C;
	Mon, 30 Nov 2026 12:18:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1AC703C0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:18:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0CBAE40064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:18:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NkUF7Q9YTz2L for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 12:18:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5EF4440198
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.41
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.41;
 helo=smtpcmd0641.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Q4WeqI/6
Received: from smtpcmd0641.aruba.it (smtpcmd0641.aruba.it [62.149.156.41])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5EF4440198
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:18:06 +0000 (UTC)
Received: from [192.168.1.4] ([95.249.253.35]) by Aruba SMTP with ESMTPSA
 id Y0KXxJUGgghIEY0KXxVE9U; Mon, 30 Nov 2026 13:18:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796041084; bh=kWyc7QZNSL846YjJMFXvI1szbEw+jYWKPBk+NhBGbIA=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=Q4WeqI/6X1r7OIzX8EV4k7iq3IqjxcJUgEzph8Ev9a4QYrHJ4elOaCH+Rno3P4Wtg
 aYpWf6yT3LlPdt9FeHvUWCH0k6MFs8i8c7jSgDnWXBtPV5eY2SPxLloSHUKChhkEQz
 zH2lfLj0StNhG3t3K5jT4bPDEoqPUmPoOXFFooN86qtQEtlZ0JIco+3PN4xnmPGVkB
 zWndCJbfGlmHEb+dpvv0ux0ptVVe95ukfHagIWtWirbtve5j4FrF4H24ZEMq2/LDPj
 c+H+7GjwjVZtfGexI4QectBt1zTjOpfuO0Oh25ZxYOtAGMc5HoFyTGwfD/1U96BowN
 04Nh1G9EFuNCQ==
Message-ID: <267e043b-1e30-4e9b-bf33-6f7ba7f90326@benettiengineering.com>
Date: Mon, 30 Nov 2026 13:18:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Edgar Bonet <bonet@grenoble.cnrs.fr>, buildroot@buildroot.org
Cc: =?UTF-8?Q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>,
 Bryan Brattlof <bb@ti.com>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Francois Dugast <francois.dugast.foss@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Heiko Thiery <heiko.thiery@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Sergey Matyukevich <geomatsi@gmail.com>,
 =?UTF-8?Q?Vincent_Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Kilian Zinnecker <kilian.zinnecker@mail.de>, Joel Stanley <joel@jms.id.au>,
 David Lechner <david@lechnology.com>,
 Alistair Francis <alistair@alistair23.me>,
 Eugen Hristev <ehristev@kernel.org>, Julien Olivain <ju.o@free.fr>,
 Damien Le Moal <dlemoal@kernel.org>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?=
 <clg@kaod.org>, Romain Naour <romain.naour@gmail.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>, Simon Doppler <dopsi@dopsi.ch>,
 Michael Walle <michael@walle.cc>, Dick Olsson <hi@senzilla.io>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
 <20261130095702.2521737-2-giulio.benetti@benettiengineering.com>
 <31035d57-5ea3-46dd-9dd7-3dbad03dbd0c@grenoble.cnrs.fr>
 <558aaf8a-06b1-4a04-b19f-043f9b660bfb@benettiengineering.com>
 <b6b3d74d-456e-4452-8dc2-bf87991a93bf@grenoble.cnrs.fr>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <b6b3d74d-456e-4452-8dc2-bf87991a93bf@grenoble.cnrs.fr>
X-CMAE-Envelope: MS4xfCLbBniUU3AsSErlN1Oa7gfsROCwD3VsNv4ufxj3M6H7SHvJ/aR5/6LM952aRPuooiK0etELGbVp62RAJNOxwUs2G9bo/u089eVHCEWO1crbuWLLMD3s
 F4+GzcXA4k7Xr/cQ8xKBLOfHzkQw2MAJXoUCBC+96xDO2xonyIqcbcr7QzKQs1XtHOAkcIZJ/7/u8tTq3ObPw+42g2irlgj3D693YW3DucR/sHIXKQKHABk1
 qiJSrn0HMxRhVFRS3ZvWcPmwhS9s1GH1sxCFhevEQ3a82BYmK9u9jloVBTSvlMSI24OKdg9tatKewMsASJP78up7ueMaNC41+OlJqPHyqHpJg9WRkwEFN3Dd
 3NO1qucer2CCUMcJQK8mgQppBothGiAuN4rQ8bwUD4FBdYbAuUmA7cwEZlqTWffhdHpt3/rwhPR0iqPOICB6qbWNM3SCXa5PK2z1glNmYDA/CD0Bgj2aeb3K
 /CBPV1a/E8KtyuKSHIKfMgN0zSxaQ3aGs8PWay3koKE+4VhyJ5CAsly9YtvgBFipxygSt8zT8F0ajZlVcX8/WyYYMiwSZF3R6kc9u9/7wM8l7Ojl6qrYfodm
 XjrTeZxO/NgNYqzVSGjoKTeX+mSDwAqOypT5g1aY+bMPIKunN43uI6JXP5SO5n1j3bnJzNAANfzPn7AVzx6wdRf4UfaRLM6R+kfQk0IMCTXSU1K8o82bL2yZ
 0UKiA4QFnQJaFg/VmgsxEGBERkyvUHye+LiQ3sbeMoosEKNuiMKR+hWPaRB3PD+0ssrV2o7PHITJ9+cZOFFkG0/l4rDV+ZjBhQ1xEjx63I1SQz708lcDaIow
 VU4Ddw+w9bJchoa7PFvAEr27WfvLP8LhCOgJDW2ChBFQzz41eTUWi2waEZYPwrcVi/NZOGM9X/HArqC/DFC0MO+64AVzM0SN1iwL3yNRiUo6EkfUyA2raqmj
 M36PgMHH1gpNyMmJVuJW9BVn9tRypjcvK3cFWhv8e56PlXre0ybgpkEf9PDEaR1W8bJNJKbVMVV+Zb/F9HcmnUrV/8pZthBmw2HSO/+4BVdlnml1kjlIOVDt
 CWxkBnaU4wUXd+fOR+gHduvU+LZtEaAEk9mlSnH4I35O54zGkr3/k8B7A6RVYjpUbNOS0e9loycBrnrpOVOuGo6XZBBZoYnmJCtdNZjq+GERdSXhApU4i1+F
 YqlCGDNClTbwPrh4nM4C0YjtNGQuQQrnU3vnY7WyE2q21wSIQfaCpLMrInMP3caBY+NQL5vcqLcVKmYNyXo363PGma3tjTQGvcOTQDiGgo2nWMVcL4F6BEg5
 RabOM17CcE9u9PuuFKCrMN/xaFWCoA==
Subject: Re: [Buildroot] [PATCH 01/46] utils/check-package: add checks for
 genimage*.cfg files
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTEvMzAvMjYgMTM6MDEsIEVkZ2FyIEJvbmV0IHdyb3RlOgo+IE9uIDMwLzExLzIwMjYgMTI6
MDIsIEdpdWxpbyBCZW5ldHRpIHdyb3RlOgo+PiBIaSBFZGdhciwKPj4KPj4gT24gMTEvMzAvMjYg
MTE6MzEsIEVkZ2FyIEJvbmV0IHdyb3RlOgo+Pj4gSGVsbG8hCj4+Pgo+Pj4gT24gMjAyNi0xMS0z
MCwgR2l1bGlvIEJlbmV0dGkgd3JvdGU6Cj4+Pj4gVGhlIGNvZGluZyBzdHlsZSBvZiB0aGUgZ2Vu
aW1hZ2UuY2ZnIGZpbGVzIGlzIGRlc2NyaWJlZCBpbiB0aGUgIlRoZQo+Pj4+IGdlbmltYWdlLmNm
ZyBmaWxlIiBzZWN0aW9uIG9mIHRoZSBtYW51YWwsIGJ1dCBub3RoaW5nIGVuZm9yY2VzIGl0LiBB
ZGQgYQo+Pj4+IGxpYnJhcnkgY2hlY2tpbmcgdGhlc2UgcnVsZXM6Cj4+Pj4KPj4+PiAgwqAgLSBp
bmRlbnRhdGlvbiB3aXRoIHRhYnMsIGFjY29yZGluZyB0byB0aGUgbmVzdGluZyBsZXZlbAo+Pj4+
ICDCoCAtIHBvc2l0aW9uIG9mIHRoZSBjdXJseSBicmFja2V0cwo+Pj4+ICDCoCAtIGVtcHR5IGxp
bmUgYWZ0ZXIgYSBub2RlLCBleGNlcHQgZm9yIHRoZSBsYXN0IG9uZQo+Pj4+ICDCoCAtIG9uZSBz
cGFjZSBiZWZvcmUgYW5kIGFmdGVyICc9Jwo+Pj4+ICDCoCAtIGZpbGVuYW1lIGJlZ2lubmluZyB3
aXRoIGdlbmltYWdlCj4+Pj4gIMKgIC0gbm90YXRpb24gb2YgdGhlIG9mZnNldCBhbmQgc2l6ZSBv
cHRpb25zCj4+Pj4gIMKgIC0gR0IsIE1CLCBLQiB1bml0cyBpbiBjb21tZW50cwo+Pj4KPj4+IFdp
dGhpbiBnZW5pbWFnZSwg4oCYa+KAmSwg4oCYTeKAmSBhbmQg4oCYR+KAmSBhcmUgYmluYXJ5IHVu
aXRzIChwb3dlcnMgb2YKPj4+IDEwMjTCoGJ5dGVzKS4gVGhpcyBjYW4gbGVhZCB0byBzb21lIGNv
bmZ1c2lvbiwgYXMgSEREIHNpemVzIGFyZSBxdW90ZWQKPj4+IHdpdGggZGVjaW1hbCBwcmVmaXhl
cyAocG93ZXJzIG9mIDEwMDApLiBNaWNyby1TRCBjYXJkcyB1c2VkIHRvIGJlIHF1b3RlZAo+Pj4g
d2l0aCBiaW5hcnkgcHJlZml4ZXMsIGJ1dCBtb3N0IChtYXliZSBhbGw/KSBtYW51ZmFjdHVyZXJz
IGhhdmUgc3dpdGNoZWQKPj4+IHRvIGRlY2ltYWwgcHJlZml4ZXMuCj4+Cj4+IHlvdSdyZSByaWdo
dCwKPj4KPj4+IEluIG9yZGVyIHRvIGF2b2lkIHRoZSBjb25mdXNpb24sIGl0IHdvdWxkIGJlIHBy
ZWZlcmFibGUgdG8gdXNlIHRoZSBJRUMKPj4+IHByZWZpeGVzIGluIHRoZSBjb21tZW50czogS2lC
LCBNaUIgYW5kIEdpQi4gVGhpcyB3b3VsZCBiZSBjb25zaXN0ZW50Cj4+PiB3aXRoIHRoZSBub3Rh
dGlvbiB1c2VkIGJ5IOKAmGRk4oCZLCB3aGVyZSBNaULCoD3CoE3CoD3CoDEwMjReMsKgQiwgd2hl
cmVhcwo+Pj4gTULCoD3CoDEwXjbCoEIuCj4+Cj4+IHRoYW5rcyBmb3IgcG9pbnRpbmcuIEFuZCB5
ZXMgdGhhdCB3b3VsZCBiZSBwcmVmZXJhYmxlIGJ1dCBJIG5lZWQgdG8gYWRkCj4+IElFQyBzdXBw
b3J0IHRvIGdlbmltYWdlIGFuZCB3YWl0IGZvciBteSBwYXRjaCB0byBiZSBhY2NlcHRlZCBiZWZv
cmUgY2hlY2tpbmcgYWdhaW5zdCB0aG9zZSBwcmVmaXhlcy4gU28gSSB0aGluayB0aGlzIGlzIGEg
ZGlmZmVyZW50IGJ1dAo+PiB1c2VmdWwgdGhpbmcuCj4gCj4gSSB0aGluayB0aGVyZSBpcyBubyBu
ZWVkIHRvIHdhaXQuCj4gCj4gU2VlIHdoYXQgaGFwcGVuZWQgd2l0aCDigJhkZOKAmToKPiAKPiAg
IOKAoiBhdCBzb21lIHBvaW50LCDigJhkZOKAmSB1c2VkIOKAmEvigJksIOKAmE3igJkgYW5kIOKA
mEfigJkgYXMgYmluYXJ5IHN1ZmZpeGVzIChvcgo+ICAgICDigJh1bml0c+KAmSwgdGhleSBhcmUg
bm90IHByZWZpeGVzOiB5b3Ugd291bGQgd3JpdGUg4oCYYnM9MU3igJkpCj4gCj4gICDigKIgd2hl
biBpdCBpbnRyb2R1Y2VkIElFQyBzdXBwb3J0LCBpdCBrZXB0IHRoZSBvcmlnaW5hbCBtZWFuaW5n
IG9mIOKAmEvigJksCj4gICAgIOKAmE3igJkgYW5kIOKAmEfigJksIGZvciB0aGUgc2FrZSBvZiBj
b21wYXRpYmlsaXR5LCB3aGlsZSBpbnRyb2R1Y2luZyB0aGUKPiAgICAgZGVjaW1hbCB1bml0cyDi
gJhrQuKAmSwg4oCYTULigJkgYW5kIOKAmEdC4oCZLCBhbmQgdGhlIGJpbmFyeSB1bml0cyDigJhL
aULigJksIOKAmE1pQuKAmQo+ICAgICBhbmQg4oCYR2lC4oCZLgo+IAo+IEhlbmNlIGl0IGludHJv
ZHVjZWQgdGhlIGNvbnZlbnRpb246Cj4gCj4gICDigKIgTUIgPSAxMF42IGJ5dGVzCj4gICDigKIg
TSA9IE1pQiA9IDJeMjAgYnl0ZXMKPiAKPiBJIGJlbGlldmUgSSBoYXZlIHNlZW4gdGhpcyBjb252
ZW50aW9uIHVzZWQgaW4gb3RoZXIgdG9vbHMsIGFsdGhvdWdoIEkgZG8KPiBub3QgcmVtZW1iZXIg
d2hlcmUuIEJ1dCBpdCBzZWVtcyB0byBtZSBsaWtlIHRoaXMgY29udmVudGlvbiBpcwo+IHNwcmVh
ZGluZy4KPiAKPiBTbyBmYXIsIGdlbmltYWdlIGlzIGNvbnNpc3RlbnQgd2l0aCB0aGlzIGNvbnZl
bnRpb24sIHNhdmUgZm9yIHRoZSBjYXNlCj4gb2Yg4oCYa+KAmTog4oCYa+KAmSwg4oCYTeKAmSBh
bmQg4oCYR+KAmSBhcmUgdXNlZCBhcyBiaW5hcnkgdW5pdHMuIE5vIG5lZWQgdG8gY2hhbmdlCj4g
dGhpcy4gWW91ciBwYXRjaCByZXBsYWNlcyDigJhN4oCZIHdpdGgg4oCYTULigJkgaW4gdGhlIGNv
bW1lbnRzLCB3aGljaCBjbGFzaGVzCj4gd2l0aCB0aGlzIGNvbnZlbnRpb24gKGFzIOKAmE3igJkg
c3RhbmRzIGZvciAyXjIwIGJ5dGVzIGluIHRoaXMgY29udGV4dCkuIEkKPiBwcm9wb3NlIHVzaW5n
IHRoZSBJRUMgdW5pdHMgaW4gdGhlIGNvbW1lbnRzLCB0aHVzIHdyaXRpbmcKPiAKPiAgICAgIHNp
emUgPSAxNk0gICMgMTYgTWlCCj4gCj4gVGhpcyB3b3VsZCBkaXNhbWJpZ3VhdGUgdGhlIOKAmE3i
gJkgd2hpbGUgYmVpbmcgY29uc2lzdGVudCB3aXRoIGJvdGggSUVDIGFuZAo+IHRoZSDigJhkZOKA
mSBjb252ZW50aW9uLgoKU3VyZSB0aGluZy4gSXQncyBvbmx5IEkgcHJlZmVyIHRvIHNlbmQgMiBk
aWZmZXJlbnQgcGF0Y2hzZXRzOgoxLiB0aGlzIG9uZSB0byBhZGQgbGludGVyIGFuZCBmaXhlcyBm
b3VuZCBieSBsaW50ZXIKMi4gYSBzZWNvbmQgb25lIGJ1bXBpbmcgdG8gZ2VuaW1hZ2Ugd2l0aCBJ
RUMgc3VwcG9ydCBvciBhZGRpbiBhIGxvY2FsCnBhdGNoIHBlbmRpbmcgdXBzdHJlYW0gZm9yIGdl
bmltYWdlIGFuZCBvbmUgcGF0Y2ggcGVyIC5jZmcgZmlsZSB0aGF0CnJlbmFtZSBldmVyeSBtZW1v
cnkgbm90YXRpb24gZW50cnkgaW50byBJRUMgc3RhbmRhcmQKCkknbSBhbHJlYWR5IHdvcmtpbmcg
b24gZ2VuaW1hZ2UgcGF0Y2ggdG8gYWRkIElFQyBub3RhdGlvbiBzdXBwb3J0LCBjaGVjayAKaGVy
ZToKaHR0cHM6Ly9naXRodWIuY29tL0JlbmV0dGktRW5naW5lZXJpbmcvZ2VuaW1hZ2UvY29tbWl0
cy9pZWMtc3VmZml4LwoKR2l1bGlvCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5v
cmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290
Cg==
