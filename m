Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B0B606A338
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aU0y3l1l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=adgMxBSS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F204F40B2A;
	Wed, 23 Dec 2026 08:55:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KaxiM0R028k6; Wed, 23 Dec 2026 08:55:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 047C040B0F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016134;
	b=pmueWuKuMRCa3OLPLcq4KU0tD/QV43QIo43POV8CKBpSc0yQntb/4mWUJOYXC1ewFGo2
	 ppNkHSPc2Ez7tV/y5BKad4HUCVj/Qfq/0DS+iSmHMnMSezDYlr5tT3Abqc7SVTeT71xfr
	 m43St3TnwDfWlVHzInknSVnWMArQBOLpp+ypmCWMzOU97sn4WaO5QHUrp409Vg2wi3EmU
	 rrZvukmEHMTXPgBP2PcTIRTyavKM0ym6CEJ8WMrXAGrsAJEcStH0ii+ozYi0USAAKsKPk
	 njCANIcZCWbxMvuVcuXDKoX+iLaB4E+uRDVOcmXm8MWgbAf4TcPzmxQCPc8xWLMZFxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016134;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=L7dnngOy0+AvL38DeLd9mdxNB/qoYrFDj+Kfpg0ciF0=;
	b=mdZZVuUsxLz7GIjUWrW8Ovfo5oKA3AaWALDDYu1I16Kf6mVJPHPlU4s0CFtt30aPwYRq
	 cwCTw0DSnvqsuFoGrVJpzGCGfhoTC/EF/JH947Q45mqDf3nOrXghnBN3PhkJtIkO5t6vg
	 R6xYA4+5iWKtHbdALLfHIXtxSjuYsxzcEBewkpm8FvUjAqUDmi+MsrhAqkj5Dh4EFoen+
	 TCDZ+oraw9V031Gp5zRFlJqOYJ3C+dKebn0xklhXrAYzfV7eM5VGW5H9p395y2u2kZUxp
	 cvmHDsrzSv/tNs3gTXZH1oAGnx5iqEc5Qk3oMylFFtyBLnOyDNxnilWfAFIAwrn/rSQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016134;
	bh=L7dnngOy0+AvL38DeLd9mdxNB/qoYrFDj+Kfpg0ciF0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aU0y3l1lU0LFmCEbUjvdzRtWKVaEs2eTst6s+WKrIp6acwBQi8sl9LcL1bNpGHPjL
	 7SWYzglfq6z9Q+WnrVguD1JUBRk8kk5mGfQvstL1n8nRYEGoBdAU3rccYnoHxWiAVi
	 UVg8d2vMY433XYAgAPFP7S7yfn/0vfIZ/zAOVxTJW5yNVDvz5Th/AzN/jcB6uF+V8a
	 LygBvWzROWgh8KkXfNWwFwjaKk8MKj6mdO2pk0cGB9f6ke2Sz+y6yD5/1892dRNwri
	 bKrdXVTmL+1kXeHY1zpFL3ucRP1NjT0RhQRwQmnqGEQRKa+rmUQiOhOP/kpgXbMYYv
	 wS7Z4surDV4TQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 047C040B0F;
	Wed, 23 Dec 2026 08:55:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F36132F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D98F460AB7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZQAk460CmEHd for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0553D6070D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=adgMxBSS
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0553D6070D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:30 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8AxQxBrV5J9gI8AxCiWk; Wed, 23 Dec 2026 09:55:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016130; bh=uswRNBtna/rAGLQt+zrDz6bgTJ4ctfyAgw4IIPBbA4U=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=adgMxBSSCTD46SCY9ww44UTdfLSfVP/vbupKHl+x/txo9fVUUOjTWICX/UDByOGJE
 2aT56LTIKm78R5TbdcMWrnKWfZtZI1y08U/dw8qp4/1xnIkur0W7fSotBm6XWQPN+9
 fvnEPjtidutl6JnsULiiqA9EC6dNKmEk9px8RtEDlEVNqk04tRgDoOcWAvMsjNvKNy
 7IqU5Ts1zrMSp9cTIYqg8voH9Hlqsxg+WStbCXOT6rFvydy+QknmGrRak0a3bOAnlM
 YVTU6DBzsAz1Mm8wbRFa9AM3LxH2aZkmF72V7JvGphmOqEpDkJAL7Q/FXPkfwa4r8X
 KItJI7XI6QvOQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: dev@matt-silva.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:30 +0100
Message-ID: <179801602231.3730859.15597654411006161517@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <d231482370e963ca52510901d3c2029753efd834.1780332939.git.dev@matt-silva.com>
References: <20250712153032.14697-1-dev@matt-silva.com>
 <d231482370e963ca52510901d3c2029753efd834.1780332939.git.dev@matt-silva.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGrsyvi3SWF8iUSNW27ESY3MLEnRPspvn9VnzSuo8ytowA12TG1SqlGuAYDzTLdr1mpHG8TKVzuV2Kdgs/QX2HwcTAgs/FNt9QMoaFnj3UTQ+lMsDNHq
 DGUNO4b/Y9rwS3ioOr7SFVBMArTkKeR/epNy2zFbSce0jnxgaWPUFCkaYVsEMHoZ0t81jiInvsKtURyCqeqh7Kmlus934F8jBtsA+WFk79aYBdwFMUfSrftk
 obceqUI6be9n3tW7QqbKhQ==
Subject: Re: [Buildroot] [PATCH v2 1/1] package/partclone: new package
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

Hi Matt,

> +PARTCLONE_DEPENDENCIES = openssl util-linux host-pkgconf

Please add zlib and zstd here. I enabled the FAT backend on ARMv7 glibc.
Both Kconfig symbols were selected, but partclone-show-depends omitted
both packages and configure stopped with "libzstd not found". Upstream
configure.ac checks for zlib and libzstd unconditionally at lines 504
and 505. A Kconfig select alone does not ensure the libraries are staged
before configure, especially with per-package directories.

> +PARTCLONE_AUTORECONF = YES
> +PARTCLONE_AUTOPOINT = YES

Adding zlib and zstd locally got me through configure and compilation.
Target installation then failed in docs because xsltproc was missing.
The man page generation errors are ignored, but install subsequently
fails on the missing .8 files. I retried the install with the following
override and it completed.

PARTCLONE_INSTALL_TARGET_OPTS = DESTDIR=$(TARGET_DIR) SUBDIRS="po src" install

Could you skip the documentation step in the recipe?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
