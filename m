Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A8F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dqYyPN+n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ihRJ5hgW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 62A9C80F51;
	Wed, 23 Dec 2026 21:50:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DQ4T1AOhxPGy; Wed, 23 Dec 2026 21:50:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 865D780F6F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062623;
	b=CzzEb2j1rlzRkoAeZmhoF3+MBIoQsHU6KlO8Bl+YLTegcMxNWXZT4GeFLm8n6qVJKQ48
	 uouXGMVhQoFjc1NRJpe/yflOy1dOlto0+je0iQ1LAAweCGK6yxTsHyn4BDLrRXBuPoC7I
	 DXbfCJvzrUXvlIvArkBErXhyR2aX4Uc3MpWMmIjF/Qyyc/4sOQuC6Pl5xCYwfkTq63Dnl
	 2KBGoEcX8lshqatGv4uAphB7CgxPt0tNncoXplMD4oxb3YzB5Au5CN913OGondechvGro
	 yhMjgmAVAtIby6fxFuEHhf26iUn+UfQZBxFyifWrkh0KwSefz2zSGdYnz+0bYS4v6mg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062623;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=uBt4SX6imHDyJM49CwLuJDzMKEDRox3WXBAl9WRBh78=;
	b=Sfm+KjU/QG4eP4suDTKuB7Cu7RXOGjwcQf/mxiRv3ZUQJcZaLScemKpwPlIgPDERy7P0
	 fbp/n2oQh8EwYK/1FHgbeWGPHIoIrZWv4WXWyCcAffIZaAqU+fGLg4caun4IRCz5Kq2/t
	 0c66U//RR4Xh5f5BmgxMrbHo6JL1ATy8sxP47u8tkuWEK+u7zmBvdm6ZXEnxX8iGwNXqI
	 ZTbQjvSI858wbad123wTfh4b3cYsrhwh8QfNu0Fq9voURsf8dDbLs6jjurvVQXWVl9lcg
	 a3P5lWHo5tj57I7ZzLh2oFEAX5uQmYiuaFrNf/8i3ISLYoLtNuTGPeVAWHSN/kM1v3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ihRJ5hgW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062623;
	bh=uBt4SX6imHDyJM49CwLuJDzMKEDRox3WXBAl9WRBh78=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dqYyPN+nSEY5mRT2rqohEhap14FN0NcLFeNkj/piSUzCOPDCLmzHCRAa3cd/RbyJ6
	 cJS/VnUWQ57DHYlwX1LDd2/jbaIVj2Ei5S4dR1m8M2W4K9A3iyfKcgV8MN5RVSPb/y
	 4TLzBerTy4RQ51fL/TW8YYjG3hrtFohQaxtAv+tiK78zVNxZDgjOw8czyvUxOZNq5Y
	 imscCduukRbmorIQnPpZ53eE0a2jl7gHMltZuU9Dw4YadgHrp/bIRQxDiJz3NsQBvI
	 6XaE+o7bn6DHdAahPv0GCLnu+6IHThSHuQRAj7fiRhOL87IvLC17JJX1Jm2eOtfGK9
	 sZjArQvNLATGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 865D780F6F;
	Wed, 23 Dec 2026 21:50:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DFC642F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C6B6180F6F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6KZ5UZdMISuY for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:50:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E00FE80F51
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ihRJ5hgW
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E00FE80F51
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:18 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUDuxpeWNkTaPgUDwxQkSe; Wed, 23 Dec 2026 22:50:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062616; bh=8LmYQICNGBNX4eVGUuyr2a7NkRP4hHk+SHsg/6jvyxM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ihRJ5hgWWhpjoq1GsYVxEIebqIm/H2FFN1cljN8vpikkmyDXJjvuimJ7+hMa3DzWo
 YEjQtcQ35rnVAR/7Xf0PyGwg+nqPDPAlU6R+wjv+omr6UAzQeDeD1xEuo8IHesDNw7
 hXDJBEeq5iW1FYZzWI/1Cm/gRQDKfrlOGVArZ0lsrqEkk6s6hehmWz3nhGd2e1sVCq
 Ct0eN1uFTgk+zGbwoAxWOs27YVfKRSXcNdbWKZGFYdLYjEFyuCIR4LIoVDlOYD/0dm
 MBxCZOmz5JHOLlu9ouDBbaMOAWGMgLSWyPJgl1zK3w73DZrN9mkHVD89b02ofONm7a
 zKhB6ZRIZWUfQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Romain Naour <romain.naour@smile.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <20250212222253.719983-2-romain.naour@smile.fr>
References: <20250212222253.719983-1-romain.naour@smile.fr>
 <20250212222253.719983-2-romain.naour@smile.fr>
Message-ID: <179806261628.1821916.9201082694628219176@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:50:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOBIkfC/26gazmScblA4T2G2YJvXeThxjpigtaa49661uaJeLfp3USWcoFUVKvmBK9b1zK+U5RhOR+KTj7QfZeiTLOpmUKahcUdc0fqMkjZVbjmT0YF7
 glvuw/C+yLVheS9YCTQLlidPWsOm3gryXPhduNt4MhmdjrWH/2ZF9dvg86s0wR5pyY+Zvd7QPekXDuF/ZNlssNNph0vSaWivVIl4/v04OsV4EkdS7/1PdBOq
 Q1o3Rb5jM7ZsBGRmxjI5xaKyZqI3i/RYcVSMBaqBRrc=
Subject: Re: [Buildroot] [RFC 2/2] support/download/dl-wrapper: use curl
 download backend by default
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Romain,

> +            *) backend="curl" ;;

I rebased the series on 9a36dce716, keeping the awk prerequisite. With a
local HTTP server and no hash file, dl-wrapper returned 0 for a 404 and
saved the error body as the archive. When I supplied a second URL it was
never tried. With --fail added to the curl command, the same test
reached the second URL and saved the correct body. Please handle HTTP
errors before switching the default.

I also passed a wget+ URL. This catch-all sent it to curl even though
the manual still offers wget and pkg-generic.mk checks for it. Please
preserve an explicit wget method here and test it separately from plain
HTTP.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
