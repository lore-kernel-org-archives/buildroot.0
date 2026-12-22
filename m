Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A86606A68F
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GQDJ4HyX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MEMufw/r
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 002CE60A68;
	Tue, 22 Dec 2026 17:45:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N9Z2ZfSJ1pcS; Tue, 22 Dec 2026 17:45:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2293F60A44
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961548;
	b=YetrKzFHuLtHWXRDoZdN/THTHpWuVy7WdjUxeccA0MG+C2f2A2KvTi9Xker+38N9BTQh
	 6VnzbvsHNliSmEKfYLg96q39jc3P8GKOPWAU0R0Tm4xi9Fn5bNQ1aakNBkf16yoWyToKo
	 UV5PZ4eCBe8EE914Linw75xZ0SDfei/rrw3O9K4hRmK0L1Ok03rVBkzBDLtSo7OO/ACUw
	 pS0GfWUZ3eGt8oMv80edUg7MmwkJ3zyCbtx2qPOHNN5xJOdqrzix9zicGCTYFC2l9z2QF
	 7C1PA1xpas3zA/loEFPUT9pslxhVEb/wHgSjuOSIDZAovBbIRCsXlWtxnNlXEODgZog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961548;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4dgMvIXt5h36cWP/lrx+hMR8ua4z4IJo34w8D5hg8Ks=;
	b=lAMcGlTTrzBpjpmYj+s5Tn/RDWP/bTX0XBs4WzhE4QiuuqQpoeEOFzk6V5o7CF5GjHOD
	 8lh6ASL8Pz3Z+Y5A3xZjY5zlWuHWBVYKYXTyLNYtjDITNI2ZAqhL0rfXzFfRyVV/l8u79
	 xO9EXLDclanBC0q32kAclT6Pgi0qJkAMoa7ktYbZrIOX/5Ck3Sp9WC17TT/8XFgQqZ3YX
	 WojfZKWs9zetnEQTz3POaQYVidFnII8xtbnekbxg3W6fd6FQDrWMMbBORsCo8jVaTqi1I
	 JntlGXnHASAEXHJDGzThjLHM9sn4taX460oxdJnVKA3ia2IORZkJXW7Uq/UdoWb4WXQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961548;
	bh=4dgMvIXt5h36cWP/lrx+hMR8ua4z4IJo34w8D5hg8Ks=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GQDJ4HyXCb7gtbknkyjE+NUVEbR/IUiAF7NyRp7v6et8DZfSuo+G5noGXU6zY8/M/
	 q/7CN/sA935hEu8oU6qA+vxC3aFyyIETgSzb1sbCAPtM+7fu5yQmbGqBwRGo3WglIK
	 LwTXVSgjFLA43QgfjZ8DdMffF6PEAlDyu9R27onDnnE/izjWW1inshfvtmUAoMFCe9
	 /sQhAEutt8X3sVTMDEmd3YiIVZosQWkx2dxJCJYrREVtrYrf9HyXsdOpeLQfQusRH3
	 4n9BMRd6Z+fdCMXvg2nzgFjpIWkGV274cAATzsdz6XG3NbeWkEpd9TNLrXDNGhCwJb
	 J16zX6TGuhDTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2293F60A44;
	Tue, 22 Dec 2026 17:45:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 23645352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 152E940661
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R44q6qIbUUtV for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:45:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3C7134065C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=MEMufw/r
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3C7134065C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:46 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3vlxQIcvW4Wdg3vlxeFbm; Tue, 22 Dec 2026 18:45:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961545; bh=pJ9T4nRfI2xDuWWtQhQGcLouk7t1k1Nrkj/cEyiVqp8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=MEMufw/rYL7sKzI9COJeiF8nEjw4TyS/lKV5R5h5iLZmkSTca5ZcPa2sC36XMdCEb
 f5G2EGd1GujyguOqcpxG9ww4airDXDkjfWHYF3SDRos91L1QGxDIRJA3JaKUORH2Ys
 PUuHXWrMuvzl16A1dYRqPBAOHnVd2W/6qhDLmgOJybeD5OTdW72Ou7oT8WiS288jBK
 L4u6WXWwnHY4xtUseogxL7nWN+wqoYiMzGSZTOcvC5F6CGoO2xUpbUK+lbxpclPdRI
 Dzw5Up74moKQxakP1u1TI2QfPnhulHWDIAGG2bCwt+ZItGbEPA81tKIqzo6pKEmsqG
 qmunjrOi+b3SQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:45:45 +0100
Message-ID: <179796149642.934420.15671898571762997349@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261023232441.2685643-1-yegorslists@googlemail.com>
References: <20261023232441.2685643-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBCObLe5BtU+h/v0s7M+5rNtvh1MdrPxbCcKWlLr8cXSSPfYnl4bVGbamruwtlS52eA5kAdIT2D07UFko9LfROJyW6T6AviAz8fy6E++gb4CRaxHX5AJ
 EfCsmC8Wqg386dBF7jvNPVEGnHOwCR2fWoA+JokgiH2dMSPPA6YiElHwP891FjE4/nxn0MwzCigMiO4eRlt9yD0o3HoZ6R+jJ1e2kVXY9rXgGFLx6QrIAS2r
 ROVf7ujsCDJTexLumcAAJVwCAJxMwFqwQX1Np0vT8RRw/C/QyLf5w+cBSMp1iCR5WS0NDVQHYrL/13VMU5o8YQ==
Subject: Re: [Buildroot] [PATCH] package/alsa-lib: fix i386 dmix build with
 -Os and AVX512BW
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

> +-		: [size] "+&rm" (size)
> ++		: [size] "+m" (size)

I reproduced the impossible constraints error in pcm_dmix_i386.h:52 with
the Bootlin i686 musl toolchain, BR2_OPTIMIZE_S=y and
BR2_TARGET_OPTIMIZATION="-mavx512bw". With the size operand constrained
to memory, alsa-lib 1.2.16.1 built successfully with the same
configuration.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
