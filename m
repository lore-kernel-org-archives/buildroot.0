Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9AE606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r09WZWzi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TIFhGcO2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89E1860BB5;
	Thu, 24 Dec 2026 00:04:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tkeN15PGKCM7; Thu, 24 Dec 2026 00:04:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A6F4E60B92
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070675;
	b=S2HUcPdGzv/R36EljTxUHBVJaVAl4/+e984qWLd7SuE1v9IF+LL193KnUA5Lkz9TWI2i
	 UJSFgSBacT1r8STj2ZzEovySsfoDRCJ615v8KnG7DH3zAYZBt1jnx3t5ORc6fgRuVYrvH
	 F6/4j3lx+mrMB9onSmjiH9C/kxVs8GCJNIICFeGEYRsXXc3OnK7xB1YgPB8dwbUm+/c9R
	 fSro48NcEICCL6ljVuK4WdrWp+bm/K4kQqwlIwYvcpAlKWzg2cTkgDVTqR1sY774Ui8eJ
	 PbZgiskhWtwKZRVg3L2jUYZAAYkjo9pASv3C5j4aw9uhJ1FtFCZWSOp7zwheoYQMEZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070675;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=kDaPbP0eiq0ksLnkRqLLHyi/1lqwRpLATXaDoPMf58o=;
	b=NxrS6JcW7fJv9OeQepU/Rmr7JvmqO0PrJ2yHtv4l2oId8i834eKoaiaORMuKockT62DD
	 lfs/nHR2m3KiVHmbETiI8bg4NGfQgiX7cGsVC32hY4osBydAhPRbyqB0bmef6BEjtgXrp
	 +FqMxsBqQSyYe1Y9fe6NREJMWOd4mJSzEMCN2GG+BBRvj4QPgwV+zO2ejdn2Yftb4sjjQ
	 pxYtAtdzUvRvvNUQ3Vjvk0urHGi3PVln84pZI0hcz+qii4tGNeho3yTGDSfGAcgMJbQ4+
	 hO5vc5QFq9LT6g0auzA3zgukEOULvhzphA504qhTUQytKU/hRFYGGYvId7oT3hp8tdA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070675;
	bh=kDaPbP0eiq0ksLnkRqLLHyi/1lqwRpLATXaDoPMf58o=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r09WZWziVvlU0h+PGIGoBhvE8VMgwCr6gP/yNwN9dB5wSGHq1DvvyZsn7kmgP6cX3
	 spHFOEmL3oeg2XuPX4URMQdCHN3tgVttdTd6s1t5X6rCHkcJk4jwP9h6MOxdvwdNpt
	 nh9TTJo50Y4z5PjEU5BA20eyphBmydrCRznizBMfC9cRXDp6SDIdaM9xjH9rcDFJ9y
	 NCDT0EuyE/vHDO1mMMwhP8+83Nw1PEl+qktYqehgJVr0twbbkiXqSe7gRaMtNZEEZZ
	 xbWfacAuNnEOx/IV9RWJugMcwdgZcgB4W+5x4Sm9/bXfOCmSbqSocdc6nzjbkAkb/9
	 ADQ/x1VgsYNcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A6F4E60B92;
	Thu, 24 Dec 2026 00:04:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 468A41A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2C93D40C17
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BfrjVeIiWQX0 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:04:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4CB9C40B87
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=TIFhGcO2
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4CB9C40B87
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:33 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWJsxqB1TkTaPgWJsxQv7q; Thu, 24 Dec 2026 01:04:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070673; bh=aZKdllILNnkX7t7vN9Xnaggxk/OLuKfM0VcxGGimphI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=TIFhGcO2rA/P79LnMxQbrJeD8OH1lJjtKdV2bupO+a3+QJgWvA+6eqQRwvjI8C4+l
 JFMnM/GnKhru+ncruUX8bi7J3XvIwbhKmupUJWd9ncFo/ze3rd60Iq43QGbA0ZfjRM
 Z1MuVlglVQkaEXMQMWw2AzFItDYzYS1+2piLC0W6h8eyi5xELWcRI7+Q5/cS0bDsdG
 fdwB9W2LrHt+h5jxY8NqW4QQ9/7kpjeBlS34PkOdvb2jVwXnVz7/k48EsXHtdO19hG
 by9kvFFcTDUAo4tcaNiJnH6g7bJC81C8HNInPxQcDymgbUR1/iCx/o8HrKCxufb6p9
 h8tHwdvLiWqMg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?utf-8?q?J=2E_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20251229-rgbmatrix-bump-v2-2-e89d8f364991@gmx.net>
References: <20251229-rgbmatrix-bump-v2-0-e89d8f364991@gmx.net>
 <20251229-rgbmatrix-bump-v2-2-e89d8f364991@gmx.net>
Message-ID: <179807067294.901642.13461217426836487159@benettiengineering.com>
Date: Thu, 24 Dec 2026 01:04:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDg4fbEjceYQl4kKiTva0UK2RiH4i6wwJ6PHAh56ZkL1cDAZVjv/mcNLwz/vRWntoegXbmEnViXwrqsc2YOUebqR0iwp4YGgj8IX0wCDinqHiRQGGEQD
 pBwfrvRs3z/MAUVoWSyi11VG8vuPrU0V3vpXRwtxpR/yjjSQrjxf2jAwRerbWiPBh7Wx5WhBMnKvUEPqeaaXKvO3vRvuBTJLr5tYHVLbJXyM/XoKFzxvfQBm
 AJOOeNN75PeZ3BB4eVwZmSy4mpgPnROJifsymtMoYfI=
Subject: Re: [Buildroot] [PATCH v2 2/2] package/rpi-rgb-led-matrix: update
 to latest git version (2025-12-22)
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi J.,

> +PYTHON_RGBMATRIX_DEPENDENCIES = host-python-cython python-pillow rpi-rgb-led-matrix

I built this with 1/2 rebased onto master. The two archives at
cb6ef3adf643 passed their hash checks. With Python 3.15 and Pillow
13.0.0 on ARMv7 glibc, both core and graphics were installed as ARM
shared objects under site-packages/rgbmatrix. I did not exercise a
physical panel.

If you move the headers as suggested in my reply to 1/2, please add that
include path here as well. Please also remove the apostrophe in requires
in the commit message.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
