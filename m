Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B4B606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 10:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ky1lx4dI;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aFkssxYr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76DA6606E5;
	Mon, 30 Nov 2026 10:07:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G3yRR0i1KiGo; Mon, 30 Nov 2026 10:07:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A7391606B8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796033253;
	b=UDftlT8FQbWw4OSntpPMGvqvEJ2g1vOb8FgDVyJFJXCNKAU94lg/Z9wqo7e8ItlTkaKT
	 4Mdmr9qQc1t2LV2o7NjkkBjCRg3RqjmtURMRmR8+Mhx4hGrqpuIrrYQfQvQLWr86tRpeA
	 RaOIzb0/RtRQFTeuti5P9QxM9FBju1/Y90nkS2cv6kZNpx1SDTeKercwR3/hRMvmHsKar
	 XOjMit5Viufpp8MHOWACYo8TG4b+bJjs+Kc0bruvrc4ZH4thYXMqgBXeUvq7lcmsZN29W
	 LyxOCnGWXnzFHyYOIhlB5NNqw8wuveKdtTv7GcQF3ykWRLtS1WIxoSyAfT+1gSoUmEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796033253;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=n1ctyfPsp8nYGJ3uYc2sytDhm1KOq72ItoYNCiFKXq8=;
	b=N+2oLYNCApWfzRXuKgeYhqdE0GNqGcfd5G/uSvNuqZro8+fRG7oWXDMcOvKzXspcKcvE
	 kRpLvne7doVuMRu9H4pJMT9HtKbKqG6aYXePwk+IFRpCezhVfouRub2Ixgh87UukPWm/N
	 BUCe95Qgy7XjmLcbGWZi2MPHrWznh9w1b7FhFjnx8rfSY3len9to21eUgSZTsY2j2HaQ0
	 KHBJc281+1n/yNe2JCPBRzRHYHT2vK79AIWDsnoFWvTMoJRICewtbGHrMM3dURGHQl+Y5
	 lP46lpQF4GlX0xmTgvplLfhlEUVsRpMweTZ5wHgehgvZwAdJW4S7EsbqFOvJnjbykyg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796033253;
	bh=n1ctyfPsp8nYGJ3uYc2sytDhm1KOq72ItoYNCiFKXq8=;
	h=References:In-Reply-To:From:Date:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Ky1lx4dI4B0cajRTXTfNVaHe2F5AIdzq/kCYpMEHZObifuDuPeelGpX8GDYCwdMqo
	 l/8W5EwRnToWZoy+LwMvkQAxkfh6w4QSm6ENVbj39HdKeybxB8HijsfUxjPV8EewYb
	 2B9jo5CB3OeWf+V7s2YKGCZJTI3O5vPHToDLYghr193m3q+cTbTKsOgBR4euT3tZKI
	 9FL3XK/PRUU8RdixH6FPAKkq1WNhnPphM24JFpU46G9/o9C3gunBvxhXAsQ/UZOW45
	 JVR1NVIGX21dR+FzYfEa92AzbSxH+on7jRyZ+CCybyMFCrAWBQS+aC2qVp1wLSvoxt
	 QNG+X1w8Hizzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A7391606B8;
	Mon, 30 Nov 2026 10:07:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C9C5712
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 10:07:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 237C540072
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 10:07:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s7p-K670FwwD for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 10:07:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2DD9840064
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1232; helo=mail-dl1-x1232.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=aFkssxYr
Received: from mail-dl1-x1232.google.com (mail-dl1-x1232.google.com
 [IPv6:2607:f8b0:4864:20::1232])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2DD9840064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 10:07:30 +0000 (UTC)
Received: by mail-dl1-x1232.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so16808762c88.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 02:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796033250; x=1796638050;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/f7dGFAuAQJzIDaOw8Hq7gw+TB/W5zKsQjWMeH/OT6I=;
 b=aFkssxYrrekkpypP/cSNJRlDGwaRsCYynb4sgF0dB2gyfHG497HA6eULym1afINOAH
 H3+J1nT1donzS7Gaj384kXf72yrD6dlpcXP2jf73BFjMdLwESrn2IvbpnyU8arREuRk5
 6mqU2tKikgbjt5u4h8Yt525ZzoD6yVfqsbpQU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033250; x=1796638050;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/f7dGFAuAQJzIDaOw8Hq7gw+TB/W5zKsQjWMeH/OT6I=;
 b=jbNIpnX+8PqicLC5t9Pa01naPUSGay5/ifEe1kSrWJD1p6slZKKEbDNLmdPihc0aKd
 uyxVV8f8326rv4SHGGWhOaXBRSfmNZfsTFJTaIVG9j/b4zULBASH8p7W/QH+WHvJR+ej
 MxysI/kvPtX7Lghh0sjNyBqD2yb3Vq9wtGnM8N9B8VAj6REcMsgyCga3Mfg0o6yEFPU2
 Rf3oEfzEUuNDdkCOql0wYLAdqUapP4tlGa8Eee9nztOLP0CqqxcdQAl4FawEqh33ul2G
 1cLdyY7ttOMxPXoEFsv6YqaBsDzXGHOiJQElLCdZSLZwvr+iOJZzU9XkiuqGkecNLqri
 eRqQ==
X-Gm-Message-State: APuU4Z8w+Egphp8VNWnxd68RKDiC89P7b62FD/rZtw6+HZbXXKLRAHpa
 IxEBOG0IKmyuS6QDuG38nKEFP6q+K2nkdgUFVxVeC7UrFgTfU4DoG/vLs8nWVUHz857aoqtToJP
 RvmSc2m+YoEMRtB0CQWIqIeR1E7qichR3PTTrrQtm9A==
X-Gm-Gg: AZFdTZd/QqnO0mTn1F7sJv6mlXzrtqxrnhAiOQ3+0XOa8gVlzAVXgAuc5WdNclJ8F7E
 v7F9qAHiincJGhZDOfqOAQuQc6kq3F4GQp+lTa8fDhAPCCa4qChs/Osdm93ULdFfeuz1rJzY5j0
 aCdHt6iQKTa/ET82+Ycj/UTUHIs+NjZ2jIHlZ/28GQXIKkl6i2sgcgpBDuwB5cFubP2uCFz1jvX
 JBQy+VdxP0EZ2gDXFxKhKZqWrRT9wcyoFKhCHwXYCgANYvpSA6kucYOYi5nJvbzM/L+0fEHh1Ii
 4q6iLL33him6iqTcZ1b/X9cN8yL1RXSdaMfiPm9rIh7j5f2DpHNXkGrzmAoNpXPAyU3CSWHLQ2W
 QQWDcYq/nlm0GmHDgxT1vE+j4DQn1x6eZLQKd7Wt/gv+XNbQF+sg7aZghmqbnOWmWZAM=
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id
 5a478bee46e88-3856c9a302amr20206767eec.2.1796033249518; Mon, 30 Nov 2026
 02:07:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
 <20261130095702.2521737-4-giulio.benetti@benettiengineering.com>
In-Reply-To: <20261130095702.2521737-4-giulio.benetti@benettiengineering.com>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Mon, 30 Nov 2026 11:07:18 +0100
X-Gm-Features: Aa3M54r9szpKsCIM6L9OP2r7B3VhuPse8im7pK0zO9MPkof6Kf2IHFelmVubvUI
Message-ID: <CAOf5uwnD10dAzgntuR5CvavZNiA3Txz-aqOGwL3EaT-+sHAgaA@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH 03/46] board/amarula/vyasa: fix genimage.cfg
 coding style
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: =?UTF-8?Q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>,
 Bryan Brattlof <bb@ti.com>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Francois Dugast <francois.dugast.foss@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, buildroot@buildroot.org,
 Heiko Thiery <heiko.thiery@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Sergey Matyukevich <geomatsi@gmail.com>,
 =?UTF-8?Q?Vincent_Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>,
 Kilian Zinnecker <kilian.zinnecker@mail.de>, Joel Stanley <joel@jms.id.au>,
 David Lechner <david@lechnology.com>,
 Alistair Francis <alistair@alistair23.me>, Eugen Hristev <ehristev@kernel.org>,
 Julien Olivain <ju.o@free.fr>, Damien Le Moal <dlemoal@kernel.org>,
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>, Simon Doppler <dopsi@dopsi.ch>,
 Michael Walle <michael@walle.cc>, Dick Olsson <hi@senzilla.io>,
 Romain Naour <romain.naour@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2l1bGlvCgpPbiBNb24sIE5vdiAzMCwgMjAyNiBhdCAxMDo1N+KAr0FNIEdpdWxpbyBCZW5l
dHRpCjxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPiB3cm90ZToKPgo+IEZp
eCB0aGUgY2hlY2stcGFja2FnZSB3YXJuaW5nczoKPgo+ICAtIHVzZSBLQiBhbmQgTUIgaW4gY29t
bWVudHMKPgo+IFRoZSBnZW5lcmF0ZWQgaW1hZ2UgaXMgbm90IG1vZGlmaWVkLgo+Cj4gRHJvcCB0
aGUgY29ycmVzcG9uZGluZyBlbnRyeSBmcm9tIC5jaGVja3BhY2thZ2VpZ25vcmUuCj4KPiBBc3Np
c3RlZC1ieTogQ2xhdWRlIE9wdXMgNS41IDxub3JlcGx5QGFudGhyb3BpYy5jb20+Cj4gU2lnbmVk
LW9mZi1ieTogR2l1bGlvIEJlbmV0dGkgPGdpdWxpby5iZW5ldHRpQGJlbmV0dGllbmdpbmVlcmlu
Zy5jb20+Cj4gLS0tCj4gIC5jaGVja3BhY2thZ2VpZ25vcmUgICAgICAgICAgICAgIHwgMSAtCj4g
IGJvYXJkL2FtYXJ1bGEvdnlhc2EvZ2VuaW1hZ2UuY2ZnIHwgMiArLQo+ICAyIGZpbGVzIGNoYW5n
ZWQsIDEgaW5zZXJ0aW9uKCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhLy5jaGVj
a3BhY2thZ2VpZ25vcmUgYi8uY2hlY2twYWNrYWdlaWdub3JlCj4gaW5kZXggNDUyNjY4Nzk3Yi4u
NjJmYTZmNWUzNyAxMDA2NDQKPiAtLS0gYS8uY2hlY2twYWNrYWdlaWdub3JlCj4gKysrIGIvLmNo
ZWNrcGFja2FnZWlnbm9yZQo+IEBAIC0xLDQgKzEsMyBAQAo+IC1ib2FyZC9hbWFydWxhL3Z5YXNh
L2dlbmltYWdlLmNmZyBsaWJfZ2VuaW1hZ2UuQ29tbWVudFVuaXRzCj4gIGJvYXJkL2FtYXJ1bGEv
dnlhc2EvcG9zdC1idWlsZC5zaCBTaGVsbGNoZWNrCj4gIGJvYXJkL2FuZGVzL2FlMzUwL2dlbmlt
YWdlX3NkY2FyZC5jZmcgbGliX2dlbmltYWdlLkVtcHR5TGluZUFmdGVyTm9kZQo+ICBib2FyZC9h
cmN0dXJ1cy9hYXJjaDY0LXVjbHMxMDEyYS9wb3N0LWJ1aWxkLnNoIFNoZWxsY2hlY2sKPiBkaWZm
IC0tZ2l0IGEvYm9hcmQvYW1hcnVsYS92eWFzYS9nZW5pbWFnZS5jZmcgYi9ib2FyZC9hbWFydWxh
L3Z5YXNhL2dlbmltYWdlLmNmZwo+IGluZGV4IGU3MDc2Njc5ZGEuLjk2MjM3YmUxMWUgMTAwNjQ0
Cj4gLS0tIGEvYm9hcmQvYW1hcnVsYS92eWFzYS9nZW5pbWFnZS5jZmcKPiArKysgYi9ib2FyZC9h
bWFydWxhL3Z5YXNhL2dlbmltYWdlLmNmZwo+IEBAIC0xMiw3ICsxMiw3IEBAIGltYWdlIHNkY2Fy
ZC5pbWcgewo+ICAgICAgICAgICAgICAgICBpbi1wYXJ0aXRpb24tdGFibGUgPSAibm8iCj4gICAg
ICAgICAgICAgICAgIGltYWdlID0gInUtYm9vdC1kdGIuaW1nIgo+ICAgICAgICAgICAgICAgICBv
ZmZzZXQgPSA4TQo+IC0gICAgICAgICAgICAgICBzaXplID0gMzBNICMgZmFsY29uIG1vZGU6IGFy
Z3MgQCAxNk0gYXJncywgdUltYWdlIEAgMTdNCj4gKyAgICAgICAgICAgICAgIHNpemUgPSAzME0g
IyBmYWxjb24gbW9kZTogYXJncyBAIDE2TUIgYXJncywgdUltYWdlIEAgMTdNQgoKUmV2aWV3ZWQt
Qnk6IE1pY2hhZWwgVHJpbWFyY2hpIDxtaWNoYWVsQGFtYXJ1bGFzb2x1dGlvbnMuY29tPgoKTWlj
aGFlbAo+ICAgICAgICAgfQo+Cj4gICAgICAgICBwYXJ0aXRpb24gcm9vdGZzIHsKPiAtLQo+IDIu
NDcuMwo+CgoKLS0gCk1pY2hhZWwgTmF6emFyZW5vIFRyaW1hcmNoaQpDby1Gb3VuZGVyICYgQ2hp
ZWYgRXhlY3V0aXZlIE9mZmljZXIKTS4gKzM5IDM0NyA5MTMgMjE3MAptaWNoYWVsQGFtYXJ1bGFz
b2x1dGlvbnMuY29tCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KCkFtYXJ1bGEg
U29sdXRpb25zIEJWCkpvb3AgR2Vlc2lua3dlZyAxMjUsIDExMTQgQUIsIEFtc3RlcmRhbSwgTkwK
VC4gKzMxICgwKTg1IDExMSA5MTcyCmluZm9AYW1hcnVsYXNvbHV0aW9ucy5jb20Kd3d3LmFtYXJ1
bGFzb2x1dGlvbnMuY29tCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0
cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
