Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67115606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TYRXuI6o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Wg6TL5p7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4522E60AD3;
	Tue, 22 Dec 2026 18:55:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id it1bgGitsGeY; Tue, 22 Dec 2026 18:55:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6E4C760AA8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965717;
	b=j+uXtaowWTljshypsI9bq6ngfTMb7qIsmMb1Hp6eRUjRQvU7Bg81cRNr+jaWzCicOjL3
	 dHRRp3FPB1+QYrjLDS5HCr6iskQoA8Y7WroMiNkmSHaf7gJSIFsmYq99WQ7Gwsdg0iIAF
	 lM6LLRQWDXQJaqq3j0M6snFaABzr1H14zUlEBQHo/xvCWD0c5Y4j4WXsKWww+9cHoLZ3i
	 AABFD9VOmuy+/PTeGPS3uzWXZSgImJ5jeUHBOf5SfSs10YJTyOYX4911wuHzS3+ST9D2u
	 sfl7o9uVBCfktgKSeCdFZX+w91E5XW16vOebw03wNhn4BxedB+2Ke+I0TikZ7WPm3aA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965717;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=l0cfdMIQELVmPAsbpdi/bSRCuJiSUY12trynZjZiyEk=;
	b=DHJ8+Kjag19fcjyJctMYk5qlZ7kFAHDanGhmY1I3K7K5d4g78VvjoRWgNelfXx3GUXsU
	 45GDG//Bt6SKI1mbteB6mbSxLweELfHdAwjRv1XNadfrSgCgXLwXibnUMmn3BV0kixvrh
	 xGNXm9/hCAn/xTmlli30QNsnYbWnXhQ8zfzWnEN6cUKNvZwaxNrHCBvEP9Ftsb7qZBBHu
	 GwtkAhTwXik8qm60nGa+IeF6Y0rcHHEJR2N7lgBgdx3JDyRxFhSozCy+yjyJuEPUYnTx2
	 FYoGvzD5jP+5znRb0Qm1lvFVjn4Kg8WT0jdXUnaJ7Vol1uH+0N6GmrK0Nlng/E4Yn9g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965717;
	bh=l0cfdMIQELVmPAsbpdi/bSRCuJiSUY12trynZjZiyEk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TYRXuI6oK5kY2BXIcDggXUiJGThWQ2io04zSGhnMEnWiHOJqTUh0/dPz8OboMM2OZ
	 8WauO8wLq2Ktnh6ymDpcb2kXs2OpULkxo8ilJIuMWsu8/tq9LG+msXObe00GAYx312
	 /AEZ8BEBE4twNRUv0xQ9pCOjrHOgreDuzDX8VqirYLi9pirbMHd5fusbiIfE4AQjgY
	 yWV/UQHvxW+/jGSpBQjr0J1PZoCeOdhiRZ7PON3XJ5lmVtiZF1lcC7qktP60DBb7Q6
	 xmd/n9OI9xpSEKTkOAX+TlmXcJ1fQxp5ffkzvFUrbPmxWBvuAH7wx4FC/ytbHjpChR
	 /LPkM6h7K4IIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E4C760AA8;
	Tue, 22 Dec 2026 18:55:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E38303B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C991380E9B
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5f5cSAq6NJsr for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:55:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DFB5980F49
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Wg6TL5p7
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DFB5980F49
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:15 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g511xAevD83fQg511xTasU; Tue, 22 Dec 2026 19:55:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965715; bh=jtDSpCnb5qv/CLyLn9nowSOqIL6TiReKGH+2ywhgiEs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Wg6TL5p7XhHHO5+DoEjXNOb3Kf3ROGbgdLq8gt0kxfnpyXe1N5wwiHyVVZgP6HPQf
 y55FxDaX7mrl0f1Bvy4DyVAEiLu/OlGDYt71zeftkDTy4cEnz93xTex9/gVu9EkDDk
 Xbcl+kLmgqUMqowuAr4viLcmUF8LZApSFx/GlB3Cii5DAHW36cBU4NORETointPBYW
 /RLsJZ06KbinuCxv20JkT3ZYj7D0KrovwDqtyC+v4c+QpKUocCr1R9rKYy3Z9pPnbZ
 42TlktaGMbRswqqtE+5WmH7y5lkN2ewl+Ph4E1nG+4j9ZUSqpuRRUGzEHglegH8XvQ
 tsgzHbxw1sHvQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: elmehdi.younes@smile.fr
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:55:15 +0100
Message-ID: <179796563160.3605261.17946340275050236960@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260316082455.1392636-4-elmehdi.younes@smile.fr>
References: <20260316082455.1392636-1-elmehdi.younes@smile.fr>
 <20260316082455.1392636-4-elmehdi.younes@smile.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFgSEAS0BL63Tc1AfvnlMN9funrRKdJovP4pbesDrSitZ5TxTl6vavcmb9rmTwjgCmeSoq3zy164l7HxzKKF4nmVrZxfDtoDF0S1703B7xQ/JOA+pxMf
 iCKKfCbvgfjdpGJ45RePjMEU5JtVVp5pN8TC6nHWffeh1CCnR5p/uQOD3VdLR2Jr/1yOT6JAJiWTbv5zcIDHl3ddP3dHiGy+eAZvKxHpKfLc4Tnbjl8ooGo8
 W1yeBDYSPtuA5OMFn9S01k/wxXdqMoMe0OyC4Ln/QuI=
Subject: Re: [Buildroot] [PATCH v3 4/6] linux: split HOSTCC from flags
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi El Mehdi,

> +	HOSTCC="$(HOSTCC)" \
> +	HOSTCFLAGS="$(subst -I/,-isystem /,$(subst -I /,-isystem /,$(HOST_CFLAGS)))" \
> +	HOSTLDFLAGS="$(HOST_LDFLAGS)"

Splitting the flags makes sense for the linker argument. With BR2_CCACHE
enabled, however, the top-level Makefile defines HOSTCC as $(CCACHE)
$(HOSTCC_NOCCACHE). That still leaves more than one word in the linker
name. Could you use HOSTCC_NOCCACHE in this branch and test the ccache
configuration? I checked this by reading the Makefile. My builds ran
without ccache.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
