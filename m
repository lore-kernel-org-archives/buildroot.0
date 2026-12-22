Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6002E606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 23:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OjTu02Nm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C21940A7A;
	Tue, 22 Dec 2026 23:56:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id On1P37rup48Y; Tue, 22 Dec 2026 23:56:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D6843408B4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797983761;
	b=qh1wUbDjav0LCR1V3Zabp3H5WBQNCBwrba3hXmVLljoQCru7SD3heXWOyIxF+/lREag6
	 UvlSQR6WFtuUGOK53/KuhgHfxzspz0wWCNq+/PN9RM5krXfHl50aUwJN9hEJPSC8zKX89
	 mz74GIjIdyj3vARH6JUe9gC/yK8LjCidgsIPUHuEYQvAdjwtKi1tyffuOlOKpZLxCxuBg
	 WuvwBvBhXoWoCbC8iXqYiQyPkavbwwIemXqCREs5ArMe2m4LeAMvl0mQ/Jtpr0PpkVTSH
	 UBgJqaBjEQDhvsroDScCjdvmiSSsHQRLVtegQDdh8L/t4CdjVn47M99MW1br8qAUdQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797983761;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=FEiydB6+mAuwzG0O0tdw8pGIaDic+XCZw47NvKJh8+s=;
	b=lGP0tVjPOzNB21Uddexm5TvXG01C7FEYiVpNiloHAXcyg4XK0sbSH9s0RSyxid70YH+G
	 Hkx6bBJl9B0Sg+yifPgV3BdRRgR+9azejmufsB0V6ivYL3aFbWfNGG2risSrKvr7/i7pd
	 YXTMxD+QxTkqonKOiBaLVXmpXlT9cobzzcvYHlO/QjmFc7zFO4QGyP5YTj+W1R5ud10KZ
	 WTHWy4b9IWvNaf1YtC3Nh9Kn3uJs29gsp6e0EPaqOs9Ju0OvTHCzk+SCU8AIu0B4oeJGl
	 BHmp62VFIlB79a9NcmNKuLHZT8HprJbWPVmkFxrQXCNkanqFJozK4Y8D9Z3OOTuai3A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797983760;
	bh=FEiydB6+mAuwzG0O0tdw8pGIaDic+XCZw47NvKJh8+s=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OjTu02NmMnYEPD7SkkfVnKPFZRu8rTWCpY7qR1TnKFkYkW72jBPxCCwQhiDjuM1HG
	 NMeFwHKusgahJ8MxsVOyGU4GZKby76BpBJOxUyilFLcGBdLf7JSVGL0KD26LEeRMsv
	 vvjJGs/DNIjOI6A+TcCjDAAgt5Bplas5sBC1giz5owhEtLZfyJuVxjWWN9UtOUAIz6
	 EjOEpw4hWSBl5/t4TYI2JdvcmtkAKZ83X/UK+u0nqAhnjHU4dtWHCGgIxwVqjJPT++
	 MKyPNKdtDhvfXI9LqUD3Ll5HGouxUOQts0fO53rYhtNY+AV4hSwkyaw268xkArvOrS
	 P8sVYIZK3xvYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D6843408B4;
	Tue, 22 Dec 2026 23:56:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DBDA75
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E50B380BCD
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YxWo1qa8kbil for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 23:55:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 37D5F80DCB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 37D5F80DCB
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:54 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 7BA222C855A5;
 Wed, 23 Dec 2026 00:55:52 +0100 (CET)
To: buildroot@buildroot.org,
	Yegor Yefremov <yegorslists@googlemail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 23 Dec 2026 00:55:31 +0100
Message-ID: <20261222235534.478811-5-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222112418.3665612-1-yegorslists@googlemail.com>
References: <20261222112418.3665612-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/2] package/python-hpack: fix build without
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 12:24, Yegor Yefremov wrote:
> Backport an upstream submitted patch that removes wheel from hpack's
> build dependencies, as it is not needed with modern setuptools.
>
> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Series applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
