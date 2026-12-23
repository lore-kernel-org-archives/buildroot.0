Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0917B606A338
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N4JXB+yU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=K1V6uQmO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA02660B36;
	Wed, 23 Dec 2026 14:11:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5I5ZjtlwmOFk; Wed, 23 Dec 2026 14:11:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EF8A560B3B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035080;
	b=e7StaR0FUL/RpRdRq8z7L33WoRYXLeLygf2vdPwiw8AMB8pZB2KKHjnPWNyJusWHtgL+
	 3D6yCruia5dOh+z/C9WKgepkQ3HjI0yZaAxMqODdyY3VVl/6hjwuE6gGi5JV9MKwEJy+7
	 8afT3E/oKe/KHb9/P1jpwbwSk1HBhqT6V4vRcwsYQsL3S5U33VZ8MijClfgwJHuhXisVG
	 HYEF0jc5oHL+wQv2oD4P0gjC7oJI49KEQJfVknANaPpHt0hU6OmcgRfqO385Egqct2HQB
	 Rr9G1DuFu/kDS2/s3TlbMXpgUaqLZSXoaLlgvgNsOmNMJ5gDxXNFfWTh6IoOyJaTXDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035080;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=gezwUi19+upF8aPztL7fBxHHfYytbELQ1U0wSGo0KaE=;
	b=i+LumtgOiBgAHrcLporRM2gje9LrEuUasiY2l7q0S3e6kPfKUqt/4JxXIN1oZbv7E57c
	 q7GHsJeNFqfqjYv+qxenjnTqCTc78rBql3tlLubSohzpxOiHpj6kBNfmdkh8NC6loKF+9
	 YQzHvi9hL3a257yUg1LM83hs03dlucTa9RNWRZSBQd5f3p4F5nCYT/m9jA21iV4K9Oj7n
	 vboPeBdBB0UefCr3qucX8Tb6mYXTy/6okmImFFDlMIaHEPG+q2++CG1ywyw5mbvJjoTaU
	 A9bTCGqMNGFixDRD9v5Kso/FLf2btuyMSwH6hKoom+DUicwq7uDwW4FCwJTCPmZfLHQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035080;
	bh=gezwUi19+upF8aPztL7fBxHHfYytbELQ1U0wSGo0KaE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N4JXB+yU0cBa1bM5CuIHPRt5wCHsjIJXNd9NYv8srpQGAmS/DjEMznbh6gN9M31Tt
	 h0gNPl0yRqW52d7vBhiC8AeklJrHHf5/hHIawZ1d2J6eUhjpFcrinXt3YbImkE/gaF
	 VtmJDPz+UGxIoKyfMIZPZipj2ZTY55WtwzOzJHVO1M5BvHV1PkKWdTMxfyO3dBElMi
	 W2vbdjFwBlH897+yOmJMlpAXWdV1pmoH0+GKRQBFDdvClr0Gu0qGyGWAX/RnkjdBNM
	 FDXEE55oJWpC57edpEzMDqclrdiufu1cF0s3xhPz2QA0DUPz6sQHxrWrTdJKOCq3j9
	 s1rsaFoXK5J0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF8A560B3B;
	Wed, 23 Dec 2026 14:11:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BD4CD330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A2D49403D9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yjSDJ-xR3Xkh for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:11:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BE2E140198
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=K1V6uQmO
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BE2E140198
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:11:14 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN3gxWkvkV5J9gN3gxGkuF; Wed, 23 Dec 2026 15:11:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035074; bh=s7/3iqZAf6CJqVO3ZY15RqKEkTS4V5uCbHpmwHstjMA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=K1V6uQmOqYBv6JMETjwmS1DKHH3kNUORlafDlUn7Ea+teupadayhVMybILHk6VdsE
 sGrRiUPq8uOFZsc4KZQ2/7th9q8pRYcMpNTfokVKWaVh4uYpd9yJQugj5eSVxUqVs8
 myVZrJxDviXK8clsWQmxyg2E5p68O0PMChZxfhhnSC/uXwHnIddrndJ1+ripnH0tnY
 TPpso1+Xd9brs+iKgpSrcmm5E5bGXcH4i0+CKSrTNJA7arPazrIjlm3EZVUxfR9wrW
 MLbMKTatz0/HlrRKvmcuOFU42DpDL0iKglGPx6cSSErSIobNQ3tq4XBJKSuiBE+pNZ
 pOVwpxFOVpR7w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Richard Vodden <richard@vodden.com>
Cc: buildroot@buildroot.org, Leo Yu-Chi Liang <ycliang@andestech.com>,
 Alistair Francis <alistair@alistair23.me>, Mark Corbin <mark@dibsco.co.uk>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Kanak Shilledar <kanakshilledar@gmail.com>, Julien Olivain <ju.o@free.fr>,
 Francois Dugast <francois.dugast.foss@gmail.com>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Wed, 23 Dec 2026 15:11:11 +0100
Message-ID: <20261223141111.3536929-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260925145521.54655-2-richard@vodden.com>
References: <20260925145521.54655-1-richard@vodden.com>
 <20260925145521.54655-2-richard@vodden.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfK3JlRm4DkUscx5hJGPYIDB4KGGDXbTCnVuXkBESMsyEm1fYbQ0TBU5I5E9GD472Yc6NsPoQ/8B4UpPp8EJmKVRfdgLV2DOIoKKfwKaEpY71+vfgypOJ
 8SzuPyYmaYcNDIlSDCy8ge1Juk/bJ/4pqAJJ8drgAts8IL1LYM747Lv18IBqCLLnMmBmenC7hUo1xSPNIQRgcUmoM1/gf5MpKaoXCY2TPxycQ1Mc9rHaDCeI
 lrFwE7HKDBgxiuCBi1NRmaT0b+Zy8WirGdFkShlVPVMNdehIOCMC6T2Q6OnHjHwGxWhjxaF3OFhjl0tTn552j905wuAV/Kmzmp9t/qLxEo/1uk7CDCpJVQDA
 4pr4s7O8sIdZFYftpAAL/Q1KJTvrNGYksB0uIuXVAuTazaCB7GjHAutx2bWKm0MfX28OMgcH/zCim7CZzkysX4QmtvPLHXe83t0KAIM1Yb19ibaHBPq+UTFo
 ZIWTNpn3LkXsNif+BkMUxcY+cBBDucwVvZ9K3dxn2aQxs6uWRiQlEpGrFKRi9rAfzfDU7IzetkhxAS+TNTKXyqFkDSTVtxgGrhlMRA==
Subject: Re: [Buildroot] [PATCH RESEND 1/2] boot/opensbi: allow building
 against an external platform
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

Hi Richard,

> +OPENSBI_PLAT_EXT_DIR = $(patsubst %/,%,$(call qstrip,$(BR2_TARGET_OPENSBI_PLAT_EXT_DIR)))
> +OPENSBI_PLAT = $(notdir $(OPENSBI_PLAT_EXT_DIR))
> +OPENSBI_MAKE_ENV += PLATFORM_DIR=$(OPENSBI_PLAT_EXT_DIR)

I tried board/foo/ in a RISC-V configuration. printvars gave
OPENSBI_PLAT=foo as expected, but the make environment still contained
PLATFORM_DIR=board/foo. Since OpenSBI is invoked with make -C $(@D),
that relative path is resolved from the extracted source tree.

Could you resolve a non-empty path with $(abspath ...) before passing it
on and reject an empty external directory? Please also rebase the
Config.in.legacy hunk into the current 2027.02 section.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
