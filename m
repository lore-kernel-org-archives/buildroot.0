Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CC1606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dciVvxp1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NNR0OiKa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7E90640BD6;
	Wed, 23 Dec 2026 21:26:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OL13ZQGc4y17; Wed, 23 Dec 2026 21:26:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 487BC40B71
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061168;
	b=qCJYLG9yo28k5p1Vn5hOVY+D7PXZ5GjWeABGREMH/S8Gh2CxuzsIu3rKN+iupoXUxLcS
	 mO8OU5f0C+/do0Avd8zjwqXRD9WrKUL2MjgD9pwyHsfnbhcSiyAg2yfDz+V34+GvHi4Gb
	 P718g9ZpY8fpUcmICvk7MEO4VoPqBZSmPtz6xBBCtwPQTI8ijgHCyi9zOZShHZUf/9p1v
	 vieqbCTnqdvBP2O59POC5LWc4oZ1NgC7rMo/P4otSA/Gb9PnYEDLaX2yoeC8DI5ay8YdK
	 OYgV54y5gniLynrPd/cyXsY3wSmJSKj7HgBylv8bjyGEWNSwZqB1WerCudDW156lVVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061168;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=mD7mGYK6qNNc0mHhF2001BUGLjGvU+/vtJ15meeh2Co=;
	b=QguI5cncvapTujWhXZf5xOSfgrJ4V1OEQMgwZSZVvWNbk4RPS3wbkSVQISrbbWRhg8el
	 cMh3F+szRcj4GVZw4Hc+6q3mCdFkZWCnzeY7CgMAyLY+GGw6NNlpYc/CpkNCdEowrKopv
	 AMI4V2XHGSttMh/H8/9ybmTB+D9yBpI70QLXmiBVC87UhItQItSFMgXm6XbBccsQ2px4t
	 Hbl6q/5+h8eZvxg0hjIEcr3hUEkbNdl36meA8+3IvIQ+UNkkLmZfSEMWTCVMLJsy9bSfx
	 yOZVpyHeTtFGyixGtmiES7IVekBjMmG8aistxykTYbP/OGd3CEZtbA3GiUyAkDqMjAQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061168;
	bh=mD7mGYK6qNNc0mHhF2001BUGLjGvU+/vtJ15meeh2Co=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dciVvxp16MYgFj040agdlXYX4w1MnzbbT0XBhZTAEopLze0hmFSIPOeKK5zURfZoU
	 nJQsIhM/0s2BM7CEz3YDs5wSDM36/Ld8ekS5UFnTdGFKb9ECEIBzXF+c117xsSmD+U
	 Faz1WGyl0A7dZn55AM4nEBFBFY/NzmT/v/Ml2z3UbN3mvVibpX9DN7ydsAcbwUu2ao
	 hLZGQt3kc7ofoo5fQ8b8Gzv7QynNinxs/7gmstKXZpTcUmXmSKaPfDdfoU5TJ3/cfA
	 Cud2MYvf+WrhW0PoO4b2N4FJKFxDJJMGk5Evqc1dq22WYiPy79gNHTxLM/S+S6lKvn
	 UuwQg9NfCNfNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 487BC40B71;
	Wed, 23 Dec 2026 21:26:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 26C8E2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0CB6A4011D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gZqKQ8ZeYSi4 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0E9C9400E5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NNR0OiKa
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0E9C9400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:03 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTqTxSAPjFSE1gTqTxPhil; Wed, 23 Dec 2026 22:26:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061161; bh=D5Yd5wOrHnB6U9T+J+d2Mf6Ku03s1utw9LpBJ0YoqJU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=NNR0OiKaRstB4PZiPVg/Lpi+xXXVpvtn1hOmCqHKJo8BtD/B9jRexNYBNkZ1L9G02
 qcnSkT9JGulANauU8RHKHUv59/3ikZy41/95IiR+mXDboH0Tj5d2gJ42heAvL2xKjL
 uBWqxqK9xvwX6Xd7s58xTbj9UaLOJr72UXi8cR6zUvqziTj17ARFRmK6Iae31tZf5g
 VNSje441mH0JEwkzlQhwP0rQKrj1KznUBZy9ehQSuKCf9RYnEnW517hc/4uxmHEePi
 cfhU6n3a0sbtKeIa0xokmmVCFVah98gWJCSwaZStEe0QGfWXwvCYj+qPtCEm2l2rOj
 c9EM3Cg5vNpzw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261005223811.2094796-1-james.hilliard1@gmail.com>
References: <20261005223811.2094796-1-james.hilliard1@gmail.com>
Message-ID: <179806116167.1039469.653657173192873692@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNcMLYTFfOXtTce7/ZkW4anQ9aSIEM5ikcspEk8bfO+ySthSZRsA2v7asuflmBg57ACZeLFm+mGlxDHjGdbijj4kj74kqmC7cZee8Ggaqut8AjpCrJG5
 /ejgfZtoHoCx9aP+wy596MedVLJMPwcUsDlxA44/cv3DmP2b/qzcxZUrww/zlTSDEleael0RF0gWPv7ebJ+q1NBTBCze1/uZO/rBONftgSt7fQfoQ4Ywfykc
 xwmlRyJP8bhyTmwBwgW6Tzieil9MHE6XCU2Xbf+49OU=
Subject: Re: [Buildroot] [PATCH 1/5] package/pkg-meson: share Meson setup
 options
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

> +PKG_MESON_TARGET_OPTS = \
> +	--prefix=/usr \
> +	--libdir=lib \
> +	--default-library=$(PKG_MESON_DEFAULT_LIBRARY) \

I checked the expanded host and target options in the reference
container. The target uses /usr and the package cross file, while the
host uses HOST_DIR and --wrap-mode=nodownload. Both use -Dbuildtype as
intended for meson-python. I also built host-inih and inih successfully
on x86-64 glibc.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
