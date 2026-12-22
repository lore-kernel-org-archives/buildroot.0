Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90CA606A334
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 23:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=R8qet0MG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 23BFB40A72;
	Tue, 22 Dec 2026 23:55:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BL_GRYKpuobZ; Tue, 22 Dec 2026 23:55:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0E076407B3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797983756;
	b=bmzqaIQ7QWpTcyJlT5gFPLw2UDZnMx+gBF0pbB3tBLNJ2Fz2XItimUwKivHlCgFL72am
	 LzlVtgfCJHzuMJJHzjkAOWRqhwTDUkjrhh3uOIlvT+7m1jaMxKGpd1D3Mp8uBSDrz2kec
	 1VGNTS4RN/nZ9M7u7rS0zWethwq117IvogvRByIYyH/HUSCg9TohVII085ansKcBZoo/5
	 ys4L1YGn0rzQkh4UfLtEkHsDxFOR6MeqAzdcpCv5bvqenE/lpQWyipEY/mjtrr0lRsBUR
	 zsPbzisaaeOA82Q/ItCbE8El8maUdL3me7gvh694t7edZZ4/EeqcKRn0n/xeUGI7ItQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797983756;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vmNixSa+iL5bE5jl/gpt5XlKo5Kep3pnt6uW1WeMYzI=;
	b=HGCD5SoNnEU5JzbI+RYZQ8UhXmY9w1oRgouLMsj00ckm3j5guKdCjEizzLaMkmXXaBJs
	 aN2qQ6N9koeHv3GLD8s+eE8IIzSGUbJael2wRrZWEKZ4GkGKufKSVCJwuLlh6ctefkOfj
	 s6sS24HKvhM+jsBIbzvnjh3LEFiiIBaap2BQTiiB5T1E+EK5LdicukAAEHerRKuNrSsW0
	 HBm6h3IR07iCcOuljG5QwaR9+Tadyo9IZJSf995CnokUPACe0z7RpkYURPtolx+uPz9tc
	 6VuwznXKUlJoyd27mXS7JkfbuI4SIjQ6KSw4CQ2RxgLod1USrRr/L1qNeMrC03rE2yw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797983756;
	bh=vmNixSa+iL5bE5jl/gpt5XlKo5Kep3pnt6uW1WeMYzI=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=R8qet0MGh9KvZW5q+cWz5UOiEWsVr0MSpvUwVJGy2Dn2kIMfmdvdX2Y1RIEj1s4ib
	 JhHlxtCprxAkmX4re/53jHvFVJdMcIibMUCqjI0Rn920Iba1cFLXrWnxZFzdAxj+i/
	 oBIdq4B2KLyhIo40hmbhDq7EUGBY0IpRRQPtUsr7hSLzcHyyZPfnvze5fLwMrDT20U
	 dyjm2e17/Ciq3DVlkjg3RDFYsgTiiUCtbYyyXzkort1GKfOczCcBBKhhORmIc9IstY
	 CGllbL0+UoCBZFAPrRrNvgwmMQYsHI2iXvtwLjykjme1by25Vc81lxw5FA4VCkEK/1
	 6ctAps+GNIovA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E076407B3;
	Tue, 22 Dec 2026 23:55:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 66C183FF
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 537786070A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O7LOb8IBo8nJ for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 23:55:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CD40F605E5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CD40F605E5
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:49 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 8DA162C855A5;
 Wed, 23 Dec 2026 00:55:47 +0100 (CET)
To: buildroot@buildroot.org,
	Yegor Yefremov <yegorslists@googlemail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Marcin Niestroj <m.niestroj@grinn-global.com>
Date: Wed, 23 Dec 2026 00:55:27 +0100
Message-ID: <20261222235534.478811-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221231747.3526480-1-yegorslists@googlemail.com>
References: <20261221231747.3526480-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/python-xmodem: fix build without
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 00:17, Yegor Yefremov wrote:
> Backport an upstream submitted patch that removes wheel from xmodem's
> build dependencies, as it is not needed with modern setuptools.
>
> Fixes:
> https://autobuild.buildroot.org/results/c895750fb33aca1c621de891b187ab090390472e
>
> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
