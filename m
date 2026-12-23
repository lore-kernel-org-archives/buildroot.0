Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162D8606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DsNRPH9H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XrIOTEyB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E6F494062D;
	Wed, 23 Dec 2026 08:56:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jsGwixy7EQVA; Wed, 23 Dec 2026 08:56:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 170A640B02
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016181;
	b=fjrkjmJe/Kz/qYbe0t//9ehQIKrra6uTlIFbUi/LdjNjVSasyOJrCbqAfAJBkuxWdjtM
	 jYYN8Ct3dO8YU/zLddtA0rv4x673k0pjrCiI6ppBVu8odtr8Nohr0Fqz4BfTHNutURoGB
	 aFHigzDsvIPz1/UpUWZffvoasoYd8ByB7Whcn0WQzXWrIFyjUvK1KTgxHnseKHdS2Ci9k
	 eLgiD5TCtDNBC0pceRraA7a4OBLLPM0cSzC9HrgA7hf5Z7dzj2q00hOm8xqZ9SJCS8omV
	 5xMkcdT/UF1mhiBbTtwtZUvY2suyMLTGlCnyci+Qp5cPAlHNvKTz8sgM7YFpvYxOOiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016181;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=o7JtUZfX8I0zkyp1vJ8oqunqhub7gcXVmvDAX/WVK00=;
	b=Alk4VuTAyOuPRihjPapojH4aFAacqIjT9JVK4vIi3+o2F1tYyU9WmaQ90h5voo8B3iEt
	 KXY2aaJLifmyZgUBYT5WK6LUUmb5qKTv0DmYnFI/oE49QOANd5fR5zDvqlu+aZKV13NK0
	 EuMQIL8Upv7RPnvSoAsjfsEYOg4VypFSva8EaFPsboIHDSKpMqp8e4imHe/3XbC47RKGQ
	 qhGEXqEw0PlOZ0reqBrMQvycWmmv7eRZul48yqXVo3CbnO241FenSX4J7dAHJzH3W9tYj
	 vYJLfERbyEQK80osj58Ej6fzLoKoIdUTNNPWY0Z6/YPc74O0J0dF23pKEp1Ii3Sx5iQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016181;
	bh=o7JtUZfX8I0zkyp1vJ8oqunqhub7gcXVmvDAX/WVK00=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DsNRPH9HikI+alK64rX9EGDPPW0J87xNO6RUf3pSIGMS0c07xnTdmDIoG4HbHU6pu
	 JDUVY+RvbnkHtAxxpeCGrH9GNDL3EnMt9wuTl/d1qj+WzTWudoD6yXIDKDB+G0RExx
	 JB3dOSTbUP2/2spr4pHBE7Tsx9YK+y6Xik4kfvOAeTO1BJQ7zphp+QqmSoHpCOxnFI
	 Kfl8JQGjctb4ffo1A1rrxlg5eFDX685tRHjsmgno4N4eeyJqgl1jwIu/Nh9EkSP9nU
	 1aAFqyUOxA56484yQxJZV5S9vgTWOZl9MC283xBCZehCVwIh13Zgt+kqDHgxvUgGv7
	 4u2ANbCwFurEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 170A640B02;
	Wed, 23 Dec 2026 08:56:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 472BF22B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3875680E95
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kI_y3WGr_ngx for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:56:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 57E9D80E7C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XrIOTEyB
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 57E9D80E7C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:18 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8vx4XK56VShgI8vxh8eS; Wed, 23 Dec 2026 09:56:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016178; bh=hHvRO/B+AUrBC59QUXjM0bu7+vsYGOyPB7z02nHjNvo=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=XrIOTEyBNwVa42muLwsIAYMf/bWTdFQgPNF1h/WzsV6aV91AYxpX3UgNCpRjpJ/4o
 jMVaVC6zJuTDNp52F4Dr77NVhOQparTM7r3c3Mv8Ch70l5BGZ5rDaUCloJm+ASACbp
 YQWN6gO7gIDey/uGTKPyq3iDpbjckGzSUmXyy3xr9e/mM6aTmeXUvYUZSNDMdlvbiA
 9lgMSjyZQ8+IZpxQLalShe0iG+8H6k2CPSG/Ov1VmBbcf+pXv+n1nlCjpa0HYqQYTO
 ua2Agc+ohprtnNT4pETccgzGhHj3DAzQG2EEqTOvjwRdmFD5P/ul8dW/uowXLpEeH0
 lrLnkPGMTIZUg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: jeanmichel.hautbois@yoseli.org
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:56:17 +0100
Message-ID: <179801602312.3730859.16586922493575124638@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260607130219.1350128-6-jeanmichel.hautbois@yoseli.org>
References: <20260424132326.825570-1-jeanmichel.hautbois@yoseli.org>
 <20260607130219.1350128-6-jeanmichel.hautbois@yoseli.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPaxoz8dfo3j9CCfai3kQ3HjSMELrcnu5Xi0eCoa6FbbCEUkMLY5uCIMLLZScVVyFX6Qi0Hcbpg8m0tlf+YtSZDJv9TP1cXxbmeIrhqqr1WQRdeUyzni
 7ychrTAE7U/9u9Fpezh/HuK+FPTLjyZDzB91dQkZOr3i1Jty18+0sMllKRhKdFq9eoJXrwwF+C0n5JecHPhB9wpu8T+dhK1rx4mOkrKc8KDX6qXBu5ACTn/Y
 DRxfiMFCan5BlOoHdA7/ao+yFUU0/ltbihr9sfXnK18=
Subject: Re: [Buildroot] [PATCH v2 5/8] package/gmp: disable C++ bindings on
 m68k ColdFire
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jean-Michel,

> +ifeq ($(BR2_m68k_cf),y)
> +GMP_CONF_OPTS += --disable-cxx
> +else ifeq ($(BR2_INSTALL_LIBSTDCPP),y)

I built GMP 6.3.0 with the Bootlin 5208 uClibc toolchain and C++
enabled. The staging sysroot contains libgmp.a and no libgmpxx archive.
For a 54418 configuration with C++ enabled I checked that GMP_CONF_OPTS
also contains --disable-cxx. I did not test the shared-library link on
54418.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
