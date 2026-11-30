Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860D4606A336
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 14:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LJ1Hw65d;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RnG2C0+E
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6122E80A82;
	Mon, 30 Nov 2026 14:43:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NO7v62H5xAl8; Mon, 30 Nov 2026 14:43:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E4131809A7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796049812;
	b=RN7Pwx/a+XP7KbO8BbrRN/bA1MQsFc80Uua80XOOFqTRo8VYVnK0+sVUQsRhMk2rRXQk
	 9m7FHcOANV28penx5gvf3F8Y0Ynl2DI2eJ7pn+fVhQ6W7thUrcThKDpDnjxjaprvTETQS
	 L/raUM85K92ARO5wsbPNmqHv2Vk0nXXRDEQKI4c3qE2ug6chSJAtnGgKnnVrHp7yj0StL
	 RGFy33Sl1k/YSpz03lMLaKaccBhL5g1TW0Ino3G/SWX43Wz/N6dEs5JDKqZHAv5VQe5PA
	 harZlj6xOazfQja3+vOuJGh+3sAdCADnyUVAnF42hQ8MFILUMswGfYLOgFO4TXjuy4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796049812;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:To:Cc:
	 References:Content-Language:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=CqMwl/6VtLf4arNSBg1VLU9otFqgxRgtEDakozPNYGI=;
	b=j8/zJzhjJZal4ZsqOzLtCLgjE7w2j16Fu8iUsEwrCFajYEgygZZe8wGpjBzJEfmaUXk0
	 4i69ysv/OriBOrVymYgYDjk2kiOGhDFpHt8dL3Fz022K/QWc03qEhA6rcEuUwaS9dfMW1
	 9GBfFrLhUb/Fo9x6wL4qOUitUnzYphvw4NTk0RoJrbH5+fMt9zPnvgYC6P3hEbiTLw9Og
	 e8D9HOBxDrQ9oNpDn3Bt+hVrnTsmSaWz0u1EMLBgRRAdKKxi5jO5iyrMMAmvxbEaiLZ+l
	 DWOXY87VvLk6Reu5tv4Q2pmrKag4IVQo08PtSkKEzxfA2FbC2GbsQ46xsbMIVU0kKng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796049812;
	bh=CqMwl/6VtLf4arNSBg1VLU9otFqgxRgtEDakozPNYGI=;
	h=Date:From:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LJ1Hw65d/BmAv1ZaCa3u1ZiDxBA4gbZ26HMeQT2V2Ou6FfEBj3BugN/J5Zp3hEg6q
	 4CObBfY53qriXdBpPQvZLFTAahbx8eR9s7HZ0Or+tLB4LYEDCNopuCnNxfNjy+8L+G
	 iV7nxclOrTBZl5P3ak09iacwSq92ENGekZSWBisFdHGAPfu4cIjgObfalOIEsqrzN7
	 Xo+kNtUMGsMHHIpoR24P0aQiA5uGZbbKrVsC/tR4KBpv+Lhk/f5caFTm9Ny8VHG8Fe
	 ATW899tX6e7vkFE+QtC81y1ogF4o4Fv3K8nr6CLQsNFAdRzAgBaBID0Ki5UUQOzyXR
	 hNzuT023LKnvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E4131809A7;
	Mon, 30 Nov 2026 14:43:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 19ED9325
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 14:43:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F38874066E
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 14:43:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DNyG4ncwFGiX for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 14:43:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8BE8E40669
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.42;
 helo=smtpcmd0642.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=RnG2C0+E
Received: from smtpcmd0642.aruba.it (smtpcmd0642.aruba.it [62.149.156.42])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8BE8E40669
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 14:43:26 +0000 (UTC)
Received: from [192.168.1.4] ([95.249.253.35]) by Aruba SMTP with ESMTPSA
 id Y2bCxLI7EghIEY2bCxWSTJ; Mon, 30 Nov 2026 15:43:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796049804; bh=YdlKVsawoz6z9sABTX7m3VwY0uvkfljfPlPU2VxfQyQ=;
 h=Date:MIME-Version:Subject:From:To:Content-Type;
 b=RnG2C0+EnoogWb1kSlsuZu5pwCVTymvwqwO1qXxVDADYcqH/0JCDuP0P3JBr/BnFj
 C+JMboKi1i8buQLciNx6j1xSaE0voth0AGQoXEiRnoRWFx+5WvnX9HXRQA3SKwoFDl
 0BNbUUWPFQdeSR41o96MF0+Z2WGGU7aASLtk2UU2UBKAFjmTvQOM22poSSAKdRDZdh
 kwG6Ojf/8LrdvICs6Olp07o26VPQaMewWDB4GBPagX/1vmYwl2HIj+8smGpFvvA7zs
 /oWx55TmqlOuhWxYpGqrVSXgv09Bx5RvDivZsVJiXXzR4yp9sdarCvkQ0kW/+70KfB
 WA/lRyxaZ3j+Q==
Message-ID: <7072460a-1690-4827-a410-b38674d80665@benettiengineering.com>
Date: Mon, 30 Nov 2026 15:43:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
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
 <267e043b-1e30-4e9b-bf33-6f7ba7f90326@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <267e043b-1e30-4e9b-bf33-6f7ba7f90326@benettiengineering.com>
X-CMAE-Envelope: MS4xfEEMzsc/a9D7oIHLeJzKjoSkh6k2EDgE9SrCmWG6FUJ47Hdx9amIzeJ8y06aCanidRwAVn50su4IRmcJt5NCNnLhjZzbCH63RSI4J3zSpbNGj4FBT7yp
 vCeaSkxU8cLAmL8qY/61up4/SQg608c6QPC2zpMW49RpqU6O3WA2LicsBJdzkoHDLE1FLtWNJ295N6rJbFAYKrUORIOhM02AZ9VJ/OLcD7MxWKpYEaLktVVc
 a1Pcv7p+Er3Sy4oM+LoW1beDVvi2G/Aki1Czlg0cIH2prg22S5Lfkuh2ZeGHNU5LlKoTtbAKZy6zRFsgaOJRL/w/vno+b4wY8uaeb360uR7Yv3efHXRfdZhY
 0QhXkLlMQECS1o4/vnFDXLgV4iYnuFjTf43sG691TZJMTvv10dptIkPJ/q1uyNsbPqvL/uL8gt83FDg46uT1QbLFYZKy20qVa6vITi+FxfkW1C2nnAfmVc/+
 Dh7u2KlX2A4ksJgdc4BVn+4UiZKbGPxNlP3pVoWmxyHnYNagZrCUIXwanAQclJixOCoSjJ6wRLFRmcAGYUFfOrQHzJOdfN/vKa1QJmx6I0CKyBXDZENGJ/Pp
 qaP2SL8oLM+YsRY6aOxLw9QEhcVHWrHi4Rk42cXAZtFIoR+KMG5WTm3Mxf4bofPUVHc8tRdbFzcGJCK+DmHdgQiQq52nRar8WSLprDJjKws5g/OV47QMl5tM
 6nsuSAqy46uhya6EOFOVWCHFc/vJ22ovga7raD7vRzFf6gMeTantP3UZmxxQTyvOaUsYRsvWVuB1G0UkDOpEBEUU+sa2wTMTGbem1C4SwWy2MCXVwQxR2ZKJ
 l4SaZVNuvJBx6Wpc9PAepD1iu99Z66QHdo8I9zpKFbfHJwEYLJpzyXAg30WIY+qTxD7OZGc2V2ZmetEocgD6anoMv8QXnmV3iVkpdDWWWy93PMV6TjAflMS7
 UXtmflZVrvhj5TZMY9jBJbR6a1q5bsVzDpTqiYBgMux8VpenZNBvzPuEgyeY6DqMOqTer3fGYKefi5WzSUlkBGu49FY640xMP3/KGDmyPmAFQujJEd2LIRU7
 KpVRf25gDfnPgxOFMGWhnIFli4qFuPIV+3YRvB9u+1D+QJYwVl19GfqHq/XmYS6a1Eu7kGmd6eUmHwluKrYJb5wLgiBCRVM9nsn90we0/cIJJH4sI5OH/bs4
 E7CJpgDcPy+G9WffskXTE4WsOAZHBWfGxmAYxsJtI/ICDNQGGa5HalcOZJVwXijUMek6PkgGTYVpoU9ppYUySPnYNQhLL3CAehoVDd59/ydSmjySSZ6AL9Q2
 fm7JYYfX8x6HMRzMmF/uWNBLixL4ew==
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTEvMzAvMjYgMTM6MTgsIEdpdWxpbyBCZW5ldHRpIHdyb3RlOgo+IE9uIDExLzMwLzI2IDEz
OjAxLCBFZGdhciBCb25ldCB3cm90ZToKPj4gT24gMzAvMTEvMjAyNiAxMjowMiwgR2l1bGlvIEJl
bmV0dGkgd3JvdGU6Cj4+PiBIaSBFZGdhciwKPj4+Cj4+PiBPbiAxMS8zMC8yNiAxMTozMSwgRWRn
YXIgQm9uZXQgd3JvdGU6Cj4+Pj4gSGVsbG8hCj4+Pj4KPj4+PiBPbiAyMDI2LTExLTMwLCBHaXVs
aW8gQmVuZXR0aSB3cm90ZToKPj4+Pj4gVGhlIGNvZGluZyBzdHlsZSBvZiB0aGUgZ2VuaW1hZ2Uu
Y2ZnIGZpbGVzIGlzIGRlc2NyaWJlZCBpbiB0aGUgIlRoZQo+Pj4+PiBnZW5pbWFnZS5jZmcgZmls
ZSIgc2VjdGlvbiBvZiB0aGUgbWFudWFsLCBidXQgbm90aGluZyBlbmZvcmNlcyBpdC4gCj4+Pj4+
IEFkZCBhCj4+Pj4+IGxpYnJhcnkgY2hlY2tpbmcgdGhlc2UgcnVsZXM6Cj4+Pj4+Cj4+Pj4+IMKg
wqAgLSBpbmRlbnRhdGlvbiB3aXRoIHRhYnMsIGFjY29yZGluZyB0byB0aGUgbmVzdGluZyBsZXZl
bAo+Pj4+PiDCoMKgIC0gcG9zaXRpb24gb2YgdGhlIGN1cmx5IGJyYWNrZXRzCj4+Pj4+IMKgwqAg
LSBlbXB0eSBsaW5lIGFmdGVyIGEgbm9kZSwgZXhjZXB0IGZvciB0aGUgbGFzdCBvbmUKPj4+Pj4g
wqDCoCAtIG9uZSBzcGFjZSBiZWZvcmUgYW5kIGFmdGVyICc9Jwo+Pj4+PiDCoMKgIC0gZmlsZW5h
bWUgYmVnaW5uaW5nIHdpdGggZ2VuaW1hZ2UKPj4+Pj4gwqDCoCAtIG5vdGF0aW9uIG9mIHRoZSBv
ZmZzZXQgYW5kIHNpemUgb3B0aW9ucwo+Pj4+PiDCoMKgIC0gR0IsIE1CLCBLQiB1bml0cyBpbiBj
b21tZW50cwo+Pj4+Cj4+Pj4gV2l0aGluIGdlbmltYWdlLCDigJhr4oCZLCDigJhN4oCZIGFuZCDi
gJhH4oCZIGFyZSBiaW5hcnkgdW5pdHMgKHBvd2VycyBvZgo+Pj4+IDEwMjTCoGJ5dGVzKS4gVGhp
cyBjYW4gbGVhZCB0byBzb21lIGNvbmZ1c2lvbiwgYXMgSEREIHNpemVzIGFyZSBxdW90ZWQKPj4+
PiB3aXRoIGRlY2ltYWwgcHJlZml4ZXMgKHBvd2VycyBvZiAxMDAwKS4gTWljcm8tU0QgY2FyZHMg
dXNlZCB0byBiZSAKPj4+PiBxdW90ZWQKPj4+PiB3aXRoIGJpbmFyeSBwcmVmaXhlcywgYnV0IG1v
c3QgKG1heWJlIGFsbD8pIG1hbnVmYWN0dXJlcnMgaGF2ZSBzd2l0Y2hlZAo+Pj4+IHRvIGRlY2lt
YWwgcHJlZml4ZXMuCj4+Pgo+Pj4geW91J3JlIHJpZ2h0LAo+Pj4KPj4+PiBJbiBvcmRlciB0byBh
dm9pZCB0aGUgY29uZnVzaW9uLCBpdCB3b3VsZCBiZSBwcmVmZXJhYmxlIHRvIHVzZSB0aGUgSUVD
Cj4+Pj4gcHJlZml4ZXMgaW4gdGhlIGNvbW1lbnRzOiBLaUIsIE1pQiBhbmQgR2lCLiBUaGlzIHdv
dWxkIGJlIGNvbnNpc3RlbnQKPj4+PiB3aXRoIHRoZSBub3RhdGlvbiB1c2VkIGJ5IOKAmGRk4oCZ
LCB3aGVyZSBNaULCoD3CoE3CoD3CoDEwMjReMsKgQiwgd2hlcmVhcwo+Pj4+IE1CwqA9wqAxMF42
wqBCLgo+Pj4KPj4+IHRoYW5rcyBmb3IgcG9pbnRpbmcuIEFuZCB5ZXMgdGhhdCB3b3VsZCBiZSBw
cmVmZXJhYmxlIGJ1dCBJIG5lZWQgdG8gYWRkCj4+PiBJRUMgc3VwcG9ydCB0byBnZW5pbWFnZSBh
bmQgd2FpdCBmb3IgbXkgcGF0Y2ggdG8gYmUgYWNjZXB0ZWQgYmVmb3JlIAo+Pj4gY2hlY2tpbmcg
YWdhaW5zdCB0aG9zZSBwcmVmaXhlcy4gU28gSSB0aGluayB0aGlzIGlzIGEgZGlmZmVyZW50IGJ1
dAo+Pj4gdXNlZnVsIHRoaW5nLgo+Pgo+PiBJIHRoaW5rIHRoZXJlIGlzIG5vIG5lZWQgdG8gd2Fp
dC4KPj4KPj4gU2VlIHdoYXQgaGFwcGVuZWQgd2l0aCDigJhkZOKAmToKPj4KPj4gwqAg4oCiIGF0
IHNvbWUgcG9pbnQsIOKAmGRk4oCZIHVzZWQg4oCYS+KAmSwg4oCYTeKAmSBhbmQg4oCYR+KAmSBh
cyBiaW5hcnkgc3VmZml4ZXMgKG9yCj4+IMKgwqDCoCDigJh1bml0c+KAmSwgdGhleSBhcmUgbm90
IHByZWZpeGVzOiB5b3Ugd291bGQgd3JpdGUg4oCYYnM9MU3igJkpCj4+Cj4+IMKgIOKAoiB3aGVu
IGl0IGludHJvZHVjZWQgSUVDIHN1cHBvcnQsIGl0IGtlcHQgdGhlIG9yaWdpbmFsIG1lYW5pbmcg
b2Yg4oCYS+KAmSwKPj4gwqDCoMKgIOKAmE3igJkgYW5kIOKAmEfigJksIGZvciB0aGUgc2FrZSBv
ZiBjb21wYXRpYmlsaXR5LCB3aGlsZSBpbnRyb2R1Y2luZyB0aGUKPj4gwqDCoMKgIGRlY2ltYWwg
dW5pdHMg4oCYa0LigJksIOKAmE1C4oCZIGFuZCDigJhHQuKAmSwgYW5kIHRoZSBiaW5hcnkgdW5p
dHMg4oCYS2lC4oCZLCDigJhNaULigJkKPj4gwqDCoMKgIGFuZCDigJhHaULigJkuCj4+Cj4+IEhl
bmNlIGl0IGludHJvZHVjZWQgdGhlIGNvbnZlbnRpb246Cj4+Cj4+IMKgIOKAoiBNQiA9IDEwXjYg
Ynl0ZXMKPj4gwqAg4oCiIE0gPSBNaUIgPSAyXjIwIGJ5dGVzCj4+Cj4+IEkgYmVsaWV2ZSBJIGhh
dmUgc2VlbiB0aGlzIGNvbnZlbnRpb24gdXNlZCBpbiBvdGhlciB0b29scywgYWx0aG91Z2ggSSBk
bwo+PiBub3QgcmVtZW1iZXIgd2hlcmUuIEJ1dCBpdCBzZWVtcyB0byBtZSBsaWtlIHRoaXMgY29u
dmVudGlvbiBpcwo+PiBzcHJlYWRpbmcuCj4+Cj4+IFNvIGZhciwgZ2VuaW1hZ2UgaXMgY29uc2lz
dGVudCB3aXRoIHRoaXMgY29udmVudGlvbiwgc2F2ZSBmb3IgdGhlIGNhc2UKPj4gb2Yg4oCYa+KA
mTog4oCYa+KAmSwg4oCYTeKAmSBhbmQg4oCYR+KAmSBhcmUgdXNlZCBhcyBiaW5hcnkgdW5pdHMu
IE5vIG5lZWQgdG8gY2hhbmdlCj4+IHRoaXMuIFlvdXIgcGF0Y2ggcmVwbGFjZXMg4oCYTeKAmSB3
aXRoIOKAmE1C4oCZIGluIHRoZSBjb21tZW50cywgd2hpY2ggY2xhc2hlcwo+PiB3aXRoIHRoaXMg
Y29udmVudGlvbiAoYXMg4oCYTeKAmSBzdGFuZHMgZm9yIDJeMjAgYnl0ZXMgaW4gdGhpcyBjb250
ZXh0KS4gSQo+PiBwcm9wb3NlIHVzaW5nIHRoZSBJRUMgdW5pdHMgaW4gdGhlIGNvbW1lbnRzLCB0
aHVzIHdyaXRpbmcKPj4KPj4gwqDCoMKgwqAgc2l6ZSA9IDE2TcKgICMgMTYgTWlCCj4+Cj4+IFRo
aXMgd291bGQgZGlzYW1iaWd1YXRlIHRoZSDigJhN4oCZIHdoaWxlIGJlaW5nIGNvbnNpc3RlbnQg
d2l0aCBib3RoIElFQyBhbmQKPj4gdGhlIOKAmGRk4oCZIGNvbnZlbnRpb24uCj4gCj4gU3VyZSB0
aGluZy4gSXQncyBvbmx5IEkgcHJlZmVyIHRvIHNlbmQgMiBkaWZmZXJlbnQgcGF0Y2hzZXRzOgo+
IDEuIHRoaXMgb25lIHRvIGFkZCBsaW50ZXIgYW5kIGZpeGVzIGZvdW5kIGJ5IGxpbnRlcgo+IDIu
IGEgc2Vjb25kIG9uZSBidW1waW5nIHRvIGdlbmltYWdlIHdpdGggSUVDIHN1cHBvcnQgb3IgYWRk
aW4gYSBsb2NhbAo+IHBhdGNoIHBlbmRpbmcgdXBzdHJlYW0gZm9yIGdlbmltYWdlIGFuZCBvbmUg
cGF0Y2ggcGVyIC5jZmcgZmlsZSB0aGF0Cj4gcmVuYW1lIGV2ZXJ5IG1lbW9yeSBub3RhdGlvbiBl
bnRyeSBpbnRvIElFQyBzdGFuZGFyZAo+IAo+IEknbSBhbHJlYWR5IHdvcmtpbmcgb24gZ2VuaW1h
Z2UgcGF0Y2ggdG8gYWRkIElFQyBub3RhdGlvbiBzdXBwb3J0LCBjaGVjayAKPiBoZXJlOgo+IGh0
dHBzOi8vZ2l0aHViLmNvbS9CZW5ldHRpLUVuZ2luZWVyaW5nL2dlbmltYWdlL2NvbW1pdHMvaWVj
LXN1ZmZpeC8KPiAKPiBHaXVsaW8KCkkndmUgYWRkZWQgc3VwcG9ydCBmb3IgSUVDL1NJIHN0eWxl
cyB0byBnZW5pbWFnZSBhbmQgdG8gQnVpbGRyb290IExpbnRlcgphcyB3ZWxsIGFuZCBmaXhlZCBh
bGwgdGhlIC5jZmcgZmlsZXMuCgpJZiBhbnlvbmUgaXMgaW50ZXJlc3RlZCBpbiBWMiwgc2luY2Ug
aXQncyA4MSBwYXRjaCAibG9uZyIsIGl0IGNhbiBiZSAKZm91bmQgaGVyZToKaHR0cHM6Ly9naXRo
dWIuY29tL0JlbmV0dGktRW5naW5lZXJpbmcvYnVpbGRyb290L3RyZWUvZ2VuaW1hZ2UtaWVjCgpH
aXVsaW8KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVp
bGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3Rz
LmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
