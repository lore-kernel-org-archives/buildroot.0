Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F37F606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VT4QVV70;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gf5F525X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6135260A45;
	Tue, 22 Dec 2026 18:54:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5fxXCLL-_0M2; Tue, 22 Dec 2026 18:54:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7B37160A7D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965653;
	b=rxm6H6D90U0xGDUZUx7PWe2HDUd8lZZQvZjqGZ7YiWxgnjX/axqpXoIu9WxtUAijkwhb
	 Sjf4VgZhS4uDXLZUTn/xiZ0Q04X2g0Q1jTDtPSlC9L8uEIV3LVssed1iAwiBvIKKCbC+t
	 2BcGewvdAI7hba+7jFnls+ZtJBsjpUJfxPLrR4hZX31ufW8wH5TtGf6wWfjM7Sdhl3tnd
	 fWKK3ab72JRT/QOxK9iNTrlOS+Aoh/LZMNDHsximkIj2J3xk+T0DH0kh2py4T6Sv7s+AM
	 bY0Hed6x8aINcPwEcU9C6c17vOn0lVmiXNQthkRXP/Y8qh45cmdNrYzhsQ6SYG61Cvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965653;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=hFMBNWVGAt3R7KTnjLm8E4lTsFd3KWYHWTEU1QVsPnU=;
	b=Hotc2q8KhuNXw0yjp4/RouzYF8f2XGNstGRgRuBWenYkFQzHIKuzccRJY6ASKFwV1UxG
	 h0Bz5v4QMq9Ms0hlhaOtfh4fkoARXk8iKX9u9vAag/9eWhPWJV8Fp/FvqmN2Nx6EzuRbd
	 A6H9CaqsETpiOO8FAxosrnwStIjwiLivR/US68Mnb0hrp5HtsjZyy/xk7y3YOpI+6wb6k
	 xOSWP2mmiJ3z9Q202QpDFfiY2LjDucmaobjOYZGAMxwQi3E3KWd1uB5M79YJ+s/ZJPpCY
	 RzYDu1814LvrJyPWzmG8SmpRN37WNYXiu1jc1R2nmVz0xGktM0IyF9Fh6myQNEuvVLA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965653;
	bh=hFMBNWVGAt3R7KTnjLm8E4lTsFd3KWYHWTEU1QVsPnU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VT4QVV70QmtDPRGOWlScGcwdi4mJX862Hrd6B8VohA5Tbp9fg1dziq1aapDSwn64+
	 64O8N/I3xPqL3gv9eKTtUTqLF3//eo/tbPym2eZxB9sTbFm9J3i30L5zc2waZly4l1
	 eLGfaY45iX4toDAepy204pYBNR9pGpR7Y3j3xnS0H12gFUWZg+bSx24onbpuo5fGpe
	 p3eBUwJvt41dTtL6IoIJZgIEcDKAK+CnqHWljoxMd5pk+Z2mOl8pe+eLsQyHMqPGj3
	 NGigQxmhWxBAImFvrh2WasM7LTAuBmdxnIbGCBj2ZXYkmUw0TnZg6g9YrOJhLetDmD
	 EZ8ENvXYkFRbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B37160A7D;
	Tue, 22 Dec 2026 18:54:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 52DCB3F2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 396FE40198
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lHplz9Phq0ot for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C9EAB40098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gf5F525X
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C9EAB40098
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:07 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4ztxQnIQW4Wdg4ztxeVoS; Tue, 22 Dec 2026 19:54:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965645; bh=tdWIb45IYS7anVqBcxxIIcqcr3obmEc5oPBkVR48c9Y=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=gf5F525XFYhL3CmV0wtOnVQfwGuw21FP6GTMiTNIyWw6quhZGmpVWOrjwoH4C+tx3
 gso0y2OTuwUvftdiZEgBqVXXqUAx1ZCQTPunPWmuzZ7aBGK4xc+otiJYnsNKfZpaJa
 fO/Dhfqi/jNDNZesQsVrnl3xAMf7ssIVWnj736nUgHPo0NTfO75zsUzjo5swLCeWJj
 3/xxoB0ucKH6tdW0lPC8fsd/hKLZoJgv7AmMpDzNeJItx0w54JDNxCfRkDBei49EzX
 5Kiw4hiGT8RVPqP1H9mbkDTcJBfHi29c165bYWT8WLx+FmqvyoCDovFItWaH9DN6Zf
 p5OepZ77NBLnQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: jimmy.wesolowski@mobileye.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:04 +0100
Message-ID: <179796563062.3605261.5158142974610455589@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260202142825.2804939-1-jimmy.wesolowski@mobileye.com>
References: <20260202142825.2804939-1-jimmy.wesolowski@mobileye.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHahtTguzZAdkFgUg5fOfLQnFlhOSXqU0r8FKP/uuVwHATWnuIwRer2mVs60IAbQHmMtDNS5bcXj9eY7ftZPm/HmnTpgq16obOipkl1vyG1yK+bdhkH5
 D1uYwK7GmlWCbEpKDrKG9rrPIWWErBYj4iRwFc3s/kFXEU6v0B8xiDhGYn7wiaNiTQh3X9WHwM513AI2prwI/VyzRmspsTbLEJtAhfd7ZkUrnoVDrm/Q+hYK
 3eXGFyeWAA9bgTcpEudiuOGVjAirb2hYInyiS655ogQ=
Subject: Re: [Buildroot] [PATCH 1/2] support/pkg-log: add support log each
 package step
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jimmy,

> +# If we do not have a logfile, just call the command
> +if [ -z "${_BR2_LOGFILE+x}" ]
> +then
> +    sh -c "$*"

The top-level Makefile prefers Bash. This wrapper invokes sh in every
branch, so enabling logging can change recipe behavior. In the reference
container, [[ -n x ]] succeeded under Bash but returned 127 through
pkg-log because /bin/sh is dash. Please pass the original shell to the
wrapper and use it in each path.

> +	( exec tee --append "${_BR2_LOGFILE}" < "${FIFO_OUT}" ) &
> +	( exec tee --append "${_BR2_LOGFILE}" < "${FIFO_ERR}" >&2 ) &
> +

Could you wait for both tee processes before returning, while preserving
the command status? Otherwise the next step can start before the last
output reaches the log. I also saw the consecutive blank lines warning
in check-package and two long help lines in Config.in.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
