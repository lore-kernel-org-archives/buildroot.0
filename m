Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F4E606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ealeCBoH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=K9BubAyS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5602240B41;
	Wed, 23 Dec 2026 21:51:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tt1_0ONAe0cE; Wed, 23 Dec 2026 21:51:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 78BEA40B7C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062666;
	b=rbtLOOSJmMampx7oq/lavYrHO1U1G37pDzIl89lzP1rjpiPwIa+vyYLJG7yC6HV9AGKA
	 I7TtFoSd9jt1eLpl1YOUzElGDy1aM/n0xYZb8YgSdEogIVpDUWiCCVWaI+mHZkbvcvddf
	 8cuO7F8Oq22foO2R2hzASLrjItSy7PIAD+SsSnaQX49xJnhJ3pd/1YMlPzFzVhuu3AnL5
	 LKNiE+vv9B7h8TugHkOvSf5jYhUnu09baf6gh3TaVKzUe/AyCvNHracSdQzP+rcKWrS/S
	 IjuGdY3IFvQHXFU0UYgf2US8NK8GI4qAlfwx1z7RIO+KrFqAUcHf3fGs7+Cq4Ve5k9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062666;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=PmVlWrqNMR1RzN4qmHGH0TtU8rGm9eIypnXJep2rnbw=;
	b=Mkof2yqVlr98kaS9/5IR5mQnQC9f3NvMIsHJgad3d4Ur5qdFEGW/8+S+A8d5rdAxVayr
	 sZdJgzG89YFbwQAZ/AoMcgi5hU+wx32tp851pThOR0k2sa402zbx4bzyvAFBJh72DzywQ
	 77th6U/fj/ucjq/ss00mFYI59zefAvJ5ogdNyLAD5zj3vNKHbRpiHAcD69OLrCJpYyuGw
	 irXuy0GEftKKjN5BJsX3hWU/1UcazNVNBMnp6pdYpgOzXDpXGltcGeIL1HFXMOe50TYvU
	 vURntIbRyLVbnsoJXVyF/w5PbsxkSlTP3E29JwbywzY//liVZ6/qwYQr1grjzvjse2g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062666;
	bh=PmVlWrqNMR1RzN4qmHGH0TtU8rGm9eIypnXJep2rnbw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ealeCBoH2xFP2AY8uzAu0pfcyFExCsdXojR+rL8cOP5/SRoNTWQ9QDv6MQoBZ1QrX
	 nyiOiDg71mMwhMP34ixBtRlG4TfdkPaF2LX9IlZ+kTC775X0l3fY0CQzSkASqV5ZrO
	 21y4pMV3Rp3LULnjsqxIoVAKAXAVh8R/WKCXTuKA1dTXj4olRQh0QZPcuMAywH5fZK
	 l7UT7UXQtRUMQ9pD7uvGEm3kAlKHCbsMotCFCtHDwQe+/070K9k2GkCp+U3q+6tWLf
	 QZUA7xnHy4atFwOH8z1mRAmo2Uv0nJXPcuDrZNVa3Vdxa5ArZjknlM7cQN6RicSXVK
	 s5W9abRrwyvmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 78BEA40B7C;
	Wed, 23 Dec 2026 21:51:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5DE6E1A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4F79580F59
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dpoMX3l4poPK for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6D82A80F51
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=K9BubAyS
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6D82A80F51
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:02 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUEdxpeiEkTaPgUEgxQkYp; Wed, 23 Dec 2026 22:51:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062662; bh=JVhiyVy6+Wv4L1EjSrHD/EmAfsREK4dpY2nRD17xFNI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=K9BubAySRq3Xt1hsX63GiN6/T4E93AadpuqjfHPK5H5Sp8dJMGsKqlRIn/jaH1Xon
 LJ97Tkaffsv9WTo3ktTHrrPi/Mkzl7RWbltedFuTuXZGH+SgfnZLB5KVzQzvU9SfWs
 s2od31OXvI83mAaxLzGEEpklHtlPQzT6slDBpiCb1MxyYI+RED5FbFoMwbOX3AO8p0
 nxCXKT7amB1s8kVN4En1yzdc4W0XFPt3U+Lgm/8JQA/j4Cs4I+YAqNoQqP1shh4rD6
 w1OB+60I3I2s+vM3nWv+h38+sqD4Iv/ZLSjyZt2YCb8XEKvatLn4LnoDHZKU3wS3FP
 G7OiYZp9Fe3Zw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <3e63e5e7893e038684aa7cc8a8521e5e18dc473f.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <3e63e5e7893e038684aa7cc8a8521e5e18dc473f.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806266209.1821916.3402956285834016951@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:51:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHM5YXjdKuPZ3moOeXDuyAtQo6vAwngI1TtkJT7YXNdrXpW+mVcbWse59V3c/UpKB6+ih322YzM1NJvrl7BSGU1EtMuOAKuCqxPkNcT/c31HCUR4/+X+
 YCkSLKIRNtAEZCO/0FId3co9rqTa7oCTXQ6gEIp8IUWnnEkW+HYvGxCeATZZSnqknl0cTBOmNZFbz5fDHd+IhRgINFMFLSnz1ketYHw7GAe/6t8bOKDS3Eq1
 wm0M6x4jDJY3fW9WgdMMz6gOQ+Jqnc2pPqP0kOKJ1sI=
Subject: Re: [Buildroot] [PATCH 12/29 v2] package/libodb-boost: afirm
 host-boost dependency for host variant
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

Hi Yann,

> +config BR2_PACKAGE_HOST_LIBODB_BOOST
> +	bool
> +	select BR2_PACKAGE_HOST_BOOST

This new file is never sourced. I enabled host-odb, boost and
libodb-boost on master. host-odb-show-depends includes
host-libodb-boost, but neither BR2_PACKAGE_HOST_LIBODB_BOOST nor
BR2_PACKAGE_HOST_BOOST appears in .config. Please source
package/libodb-boost/Config.in.host from package/Config.in.host.

> +	select BR2_PACKAGE_HOST_LIBODB_BOOST

In odb.mk the host-libodb-boost dependency is conditional on
BR2_PACKAGE_LIBODB_BOOST. Could you add the same condition here?
Otherwise host-odb alone would pull in the Boost selection once the file
is sourced.

I tried both changes locally. Both host symbols were set with the target
integration enabled and stayed off with host-odb alone. There is also a
typo in the subject, "afirm".

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
