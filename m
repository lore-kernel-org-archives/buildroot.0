Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4584E606A68E
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mmRsW4T0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=U1jZNWcD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1BC4360816;
	Tue, 22 Dec 2026 17:46:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9yZWZJIb0nth; Tue, 22 Dec 2026 17:46:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 345C0608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961570;
	b=BCGofh6b/V22ULDBWxM3c/xALfswjeXCgOWpKPl+fIjj3w5C2PqMoo0G0Pec0KwCN2iq
	 +pYTB39TG7UcFjNOONN2Kw91M5ujbI+LoegdGz9iTgpdQnR5Q6h+6yt2hkBIb3qi4TlWy
	 sxnivdft3kDLzxQtMUDqyQ5ODBgoFH90fdyP7Y53/j7+tS1celkuUAvSKdpe/zx1p0ZzR
	 +64oI0P0s5M/qYg9eiSTw8jV6CcWYiWj2g9uwW/NH5i2k5k9ctaobF/4abmb/4sy9M9TT
	 TwjXNDoEprEyIpvIOYhU/I578q/pQEZLLeJOesBe9hY0HrUAwFFLzhNj80E1wG/L+8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961570;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Bc65y1gUi7guufTKMOTt+YTfhddiaCAW9ugxKLzeJfk=;
	b=B6PdtOURuhvhpOQq4Krm0KIb6/nRA62Rmjhc23dWaXfWrwIyuGp7TFDTgIpAaqOCDNPH
	 tq0xtTqURDBa2uN/nF2icJKhPdmL6G+hKJMCgh4tAJIsaZbrJhlTu6BEDTw/h+36abhgw
	 vUHI9ZzBeC/YMLlI6pt8dlwj1XKoKWFAzcUX7qm9kEqnyokHY83RC40JkiwpSeWaxwy31
	 yNjGqQqta3Kdj33ax2otMEWTiZyB91DUMKR/E5jMfEA61cyl8y0LHmnYf6Yl5Lo4fC9im
	 eYylOBQUbTyyzAIrAEyPKB7tUC4FTtpMtMD8BtzXSBZMgtegZJndNXAYfei+nzm/MIg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961570;
	bh=Bc65y1gUi7guufTKMOTt+YTfhddiaCAW9ugxKLzeJfk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mmRsW4T01xr9Cnuh2BIY56VexBgeSHWXu5NujyyHv1D7lhGHQ4tY2ReM8ua5ZXFaA
	 DNeNF6BIb6eCDLjohAZFlhLejl9f2OPXTXuAf7ZPGKDbVXb6/5R46V1aks9WnsKD75
	 JwxIkf4Iz2k2XfC77a4AvIk1iyMnuJG9u7H3uZbDqVQLnimUg7v2L7kyMKt5lUJgqs
	 xoioR7oScCHhiz03oZkedINCZ9eUltPEhpHx8wNIEOYdp9gFZYJxvy1AgC9bY9/F3/
	 f3XH6y1LnTvoQsA9RRUsglQEzVvNP/QvR2MZFq8exIqG3cX5W88KhbtoacXF3dlBNY
	 m+35yqJpN+snA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 345C0608D2;
	Tue, 22 Dec 2026 17:46:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 15CB2352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0696C40149
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1DOzPv1OSVqv for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:46:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 28917400C8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=U1jZNWcD
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 28917400C8
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:07 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3w7xQInZW4Wdg3w7xeFhI; Tue, 22 Dec 2026 18:46:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961567; bh=4r5hdrEGBTZCSNCx8ezv9Mcsn2hk1bPdIuXJQwzP+bM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=U1jZNWcDaQfKCOtr39KGwEsnAKR9AIdJHKefYIFNbvNudeN8yLK8mqAqPM52IeS+w
 i+mQJgJfR7sR1SEEVf5Hbn+kEsKGZqCi/IYqWhKeIo/sO6BVpfLpcqaJU9kSmWepgT
 CIQOsMk/7OwFto5KzsEFF9lfzvYTTA/U8/kFevtEzuWnmvOZUH7Z20WYItBsHj3o9t
 p5JGlqF5OWAO7zLqVpXJJpZcBti6X463bZgPvhvb+y9VNNS8sm0ECzfqJQ/meMku9m
 obr/cq4bwY6uL00e88zS9n5cBzu/cq8rIZZccQi+gjXsvZK/rv6MFsq8RA3Ku4igsB
 NJc055IvMMSqg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:46:07 +0100
Message-ID: <179796149662.934420.9731294605815046487@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261103080748.3945161-1-yegorslists@googlemail.com>
References: <20261103080748.3945161-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMrnimAKngsJH+xMC75PH++QLniOWayt9egak7aqrD/0Kd4s3NnyFm/tQA1JQ8HcfXM3jLEshCRhEeQoMgmqrVKd+mnDiPUUShYDV3S/VVF4Qkze9zmv
 QINVgXeOspvDrluLTM4gwoCK6Nle9yH88Us/jWv+O1NR1Txwm+XUDFivxORAJfuB3uf+588vavMKitsDZihhV1eLoHvl41r3m1oY8klDs+C4+vOgxA3H0T20
 NT4EuHDegLreFvxjQeV6B2YVga4jh9SqnbRUTW+bY4jxgpkZCzEkiDKZrD5CGT7ZME1GeBF1v6B0zHakk1Auhg==
Subject: Re: [Buildroot] [PATCH] support/download/git: fix cache update with
 stale submodule commits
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

> +_git fetch --recurse-submodules=no "${@}" origin
> +_git fetch --recurse-submodules=no "${@}" origin -t -f

I reproduced this with a local superproject and an initialized
submodule. An intermediate commit referenced a missing object and the
tip pointed to a valid new commit. A normal fetch failed with "not our
ref". With --recurse-submodules=no the fetch succeeded, and submodule
update --init --recursive checked out the expected object at the tip.

That matches the downloader's sequence. I tested the Git commands in
isolation.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
