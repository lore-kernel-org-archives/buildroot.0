Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233B3606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I7ktriUI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AapdbhzS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 00B1860A94;
	Tue, 22 Dec 2026 17:46:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SGsfDgyU9Q6m; Tue, 22 Dec 2026 17:46:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0607760A70
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961600;
	b=NHE97E6baT6s2K0TBCO8w9H9bqKM+BA9gLzVRESKfl43f+XoHLRY7yax8ujml08cdKDb
	 4alpTsCRWiqv6+bjAPLvxZA/FgtWJoSBzMDp4AiZx2D27aDTcHTDa66eGEDw1pseNp2L/
	 brOP6jdKiXb3DbV6dQC2o5IA6OuYF9momXP/StEmlAN/5jeXvoUxuyNEqV38O2kN6ZkbS
	 XfqU+d9DUAFV0icBn1S6IGJ5d+krWEUUoxuiRCTSG1cyDV2cwSSC6/YzEB0ewu1F+VR9J
	 +hzAyGGk12i/FKL82NYTkwNClnTNKzAMsJYE4plRlZp161jP7OphvaTdoszR+xA5gOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=y51k8Iq9BwdwxMEgusBzTH6bUdAn5VCRDSV66aMYAFw=;
	b=nHv96gnTJVNE8uf0nfRgEwDJ6lxu0KphlrWEsAcHjK2ijTz6gNIeL7hK2XPNPz+Gw4Hy
	 MD31oJ3+ukg9dr2At2n1/e5KzNqEg3o5GruKl9KzeFKZWTdNhBcUG2op7bVlfPvqPgeaE
	 P1J3cYcoFYSTE2qZzsSR3vX7cw+SYHK0KGSkF8Rg3FT2BwtVgEPUi996V/Gksg/4J1pCu
	 CyFKNE/5ICiSKZoATe1mw43w98k/JC2gRQuQU8KAOnR1kiCg4STn9QQWIOCWGPtx+uX4E
	 IM4RGpvh5vybrZYC7g0k2M2dsgU/9dlz/9ctwIQ4eFxr0RC1F88nMARD7arHMWCOiUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961600;
	bh=y51k8Iq9BwdwxMEgusBzTH6bUdAn5VCRDSV66aMYAFw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I7ktriUI99rcvXngU8DUvBXK2iv0iXcxxcQwXfzSEXjuCNqqswN+wxMS3qr9JBgIP
	 a2gskgSUkBVB9yVN+TPgm8g2nyfle6PFI37AcT4ngQcDdh6LU87yAkRBIBE6Cit2FN
	 PIyby+o4vK0hLMsQu9o+h/pleHTHKkt5cxFwwHaNJhElNj1HubPlbeSAze20vY1Gtf
	 sqIoK4S25F4mWEwvhfvvPNiac6/IpfrEadz++9bIcw90QjuX/W+S1Fe6cHHoVIwxXK
	 MR4eYOV9NJh8KJKQD54UULhWuWBmYGUyN6tKEacD7Oe4OzBOl9LeQkRtU51VQqPqhX
	 Kbd9ATlGDgaRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0607760A70;
	Tue, 22 Dec 2026 17:46:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C105C352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A69D180E03
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6L3FDPYeVHC1 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:46:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A230980DEB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AapdbhzS
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A230980DEB
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:32 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3wUxQIzzW4Wdg3wUxeFp8; Tue, 22 Dec 2026 18:46:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961590; bh=W7td0Wh9/xVwO0cfAwU9Gj6jsP0+aMGztiCfSiuwBgA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=AapdbhzSncQWagEo+iMKz6UcwrZJSRaTB6G2Z9Lukgdfme+n4/OeSrTft2mZiory/
 nvsd2uK71IdRgO1Seov5EVJc4eDAtf7yn8u1OfGUof9TR1/Ljv+uZzuEFA5L1trnBg
 pUkOtYz6dk8+ypA1gIzaY602z4a/UZjgMLLXjK6JU6ncsvjqbzDYdeZTWI/xRx28K7
 8X4pYncZIoIM0U/cug/mfzwPB4rUVXh5euL6Meq3IQm+l6wu5LbABCAMNbUftVGwAc
 LHIGEAxef/dSf/giODTffXk+UJaqynNOyAgUmZ/rzLiUY5tgv2IfWjVKBl1angfNdO
 QRy77NUuNOriQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:46:30 +0100
Message-ID: <179796149713.934420.16031617612906173068@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105132258.1868556-4-yegorslists@googlemail.com>
References: <20261105132258.1868556-1-yegorslists@googlemail.com>
 <20261105132258.1868556-4-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGAJXP/qfiZ7/rGtAyuQApl2Ez3fE7a4FHY/Rf6UCM+LKMYS4SHZB7wL8EBTuZMf3PLYt72APjlSuphc2Q8rjmbN8NDwclX5d/9kNQCF4Q66270t2Mz1
 V/Ex0VZjDkg5T3x9V01A61ziYWwrHYgmRjRSQ+Y3A1FizWPh0BOLdgtLSrhpmCc554AC59tfo4a3MuI+lqVmh08dmSJtYesgA/jORyrxltx5MWLyFQtVWz0+
 iAZaQuBdI3ul92E5gS4XFK+YuQCxiSTyxPiUZ7taS6l3WHuXVIrOohqEdJ/mNoFCMVAyVrcOnV1tqNUBZQedfg==
Subject: Re: [Buildroot] [PATCH 3/5] package/bitstream: download from
 download.videolan.org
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +BITSTREAM_SITE = https://download.videolan.org/pub/videolan/bitstream/$(BITSTREAM_VERSION)

I downloaded bitstream-1.6.tar.bz2 directly from the proposed
download.videolan.org URL. Both MD5 and SHA-256 match bitstream.hash.
The new site avoids the mirror selection step while keeping the same
archive.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
