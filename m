Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16274606A336
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LnEOE6FQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jYfJ73F4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E73BB60A81;
	Tue, 22 Dec 2026 17:46:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VSzuMuqi-BKZ; Tue, 22 Dec 2026 17:46:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 69654608F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961613;
	b=NaVrUo3KjdJH18mC8cRUMPCAGz8JcICgioXz/nBO1LpzBhFI+75XsUPMkzoNRyU5XrSu
	 4KDha1cJWFrJbwKvYSIFwKwjpX5ZhNA7uUyyleip4k3xAsvvFZ88jugpkMyUYuBylUb/h
	 ebByUUH6u1UAXrLwK7QNR7wbOUdoby0DTAq+aPaR1jrFhNnGDE5v6nlCfLK2hVnc0wCdz
	 1WKSPKxR6kLLYrPgc7Uik7iAbLY3jy1sNPmvMcz2KxfWSV6295q9klyFwGloEixmVFGlq
	 XpuKflyRBenhGxMnSiXxJzZWTFHTLUfGxPE/OWT8DAj+KE5jk6ZyKPfmLfQ8cC45TvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961613;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=utbNMy8lQIcQxFsqoSvRmDrOv0WcPBkJks11v4UBNU8=;
	b=dovmSjQu9xfb9RYJrqxYrtwGODDIIm9Zs21dJXy7nrtT4lqujYVS+JPpPr2OaWqMU0Yq
	 T498JLePuIOZBoLJ5B6pSmArn/fgWL2sG5Kh7pFlKEUNIjRZdgnr3eLDCsTGZG0/S+Q4h
	 dkxfdcKaRzCYUYoMFPhktkIiMQ8qpGbsfaLQ18oDiGOwoKrFeFo7mJKkpch/RyZUS81YR
	 wbHcllseQ/Nz4LqS1XIcJewxLrZc1SSeX6EPAw6V0mwHBkxW4xU3dGIWSZA1bgRTQ9OzZ
	 zCOAGrKy/4a7GD1eduikmiG29RAe2iErR5hI0LWs7fQU+XZT8qUyrkXKaDjfWD/k+3w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961613;
	bh=utbNMy8lQIcQxFsqoSvRmDrOv0WcPBkJks11v4UBNU8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LnEOE6FQ5BY1OTlA0VjEO041Rr47W1Y62br4l024nwWlGF3P9LDXgQdSKU1+HhNj0
	 iOPWnF0SiUEsliJuh2TanENisYgMFJbf4+kHQuYb9+2PoRYHw3/MGsiJwLWOaTNhfe
	 2kthAtQwWi+WwoA7j1JHuIqseb1up3OV/z7TJcwZHInunggQcqrPcRBz21fRqgY/Ac
	 xktrUhpj0S/mYPWj+Rq4RTLad99AxLBNImuLH5BeVM/EBoyb0QJtaj34naKRRRGmC/
	 AUGeYCC8yM0qRW1hsFkQESlXebJWjT7OUyyZtgcUp8uBDEVQrO9zxKk/wqH0oy80Mn
	 m6Pd40gHdoh1A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69654608F0;
	Tue, 22 Dec 2026 17:46:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E7BC3105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CD5EB80893
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ga-pNyCsy6av for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:46:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E7AF7806FC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jYfJ73F4
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E7AF7806FC
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:51 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3wpxQJAhW4Wdg3wpxeFvS; Tue, 22 Dec 2026 18:46:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961611; bh=4pt0EfDoNw6LAK+V/5eHYvUvvGqh1G28EmqMMyFlkGg=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jYfJ73F4nEKPgHwzKrOvbocmDO/pemIOJYfyzaCSGcH5ysv3Z0Vg3eEk++a+cdK07
 CXzupsPuxoVGAvJ6D+BDC7Zx+UV2hUYkVzXbZDy6L/mUBqiI0a3NSYOP2GSnOC/GRM
 sgJ3LkleGGqcOVYh77B1OxZOxW9hUVJ/PYFICA3ZxvAL3yBFLoOMhx8MkLVWCcL7Gq
 167fi47Y+cKJ9qmvM09xNSqejmswvyiUfZTHCru5iWeCA/+vte9/K+qXdLXPOgW2Qt
 2SDsXwPoPY4L2RhJck95orSJzZ2//rf9kNVwK6z+JeIxIrY8ByAcJzaLE/KEtrj9AE
 qlroGmp36PQeQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:46:51 +0100
Message-ID: <179796149726.934420.1190605462681950684@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261106090403.1169596-1-yegorslists@googlemail.com>
References: <20261106090403.1169596-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfL5ipjGwzZFju6AR66Ud4zu3FfI6zv4CgD2Ks0y4e8gbArwoShLcuLNcmdw1gHdVNSg1It5ocvB1x0wdaKrHojTTH+XX7s0+wtF0XfFwXZWpL0yAdPBv
 kHUMrquUyu9+FOxNHnIanisK0UMHR4Plbjg+UQTiaO0pNmc4YdCIYWQajFsKYz1D1y6L+kVsMc2xyWqPXivpEWwAhBn3Aa9D9iGvD3R+Bj+wFMHZOxBqexJz
 K7EUC5e0/NgXLs+9qY34XkTWVXTcb7SfyHqoXGbPPSIQ9ldJBFpAjtMYtyFEejEFsPaB6DA00SGdPqFOWSMeTg==
Subject: Re: [Buildroot] [PATCH] package/lcdproc: fix build with GCC 15 and
 musl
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

Hi Yegor,

> +-#include "getopt.h"

I reproduced the conflicting getopt declaration in shared/getopt.h and
the subsequent error in lcdexec.c with the Bootlin x86-64 musl
toolchain. With your patch, lcdproc 0.5.9 built and installed
successfully using the system declaration.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
