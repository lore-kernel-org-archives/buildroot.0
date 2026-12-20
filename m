Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6765A606A32F
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 01:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ewIfWghw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A7FE81292;
	Sun, 20 Dec 2026 01:18:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CzE2Vp5KyCgG; Sun, 20 Dec 2026 01:18:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7468581296
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797729528;
	b=hw1lkXSX/nr0TFXm2y3Ft1fxtlOnF+SINos5x4xH1lAVkdDlsaS2cY4+PQQudVWhIAK+
	 2A1mWyo2RXgeRAjF9cM+I6iMYyn+ZbYCc6ipZ6xqbgqulGKkAa9UMg1+bkTPOSBOPLgoR
	 PFLMuVCDbPuCfFY/2S0PEhiDQeWaTMQQklfXeYi+7kig+mtgohAPS+qkLNpk2iEvRZq80
	 /HMNODP3bPeoff050ZUnX00c6vj/TePCPNeX6yGKv17oibnwoqM67L/+5/vPO20QBiarG
	 vS6An1KNHR86YEETGPDjS3J/C11Zg5iOld0NAaZJDQTbHYgySlMlHbXnFHFvdlsKq9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797729528;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=P/RqgMD/mS1PeF7rq91waMz1H4oiY001XXB9l/LWVbs=;
	b=PbmNPBVfwVzWZF6QZ6Folk01ZSI/gsScTUbS/PEY4F11Xg6B3gLgXLT/kK1EM7hM3cZA
	 KHTZOXbg9lEw9PpzBrWKH3B9xvwNM/VjkhpBS/H7HdR8Btz7qAKQ5B64FNYWOCyzkhC+Z
	 u+jDOL6APcFhHQIblp5iKun4mVPVDm8+R1CAZKHk/mSo7wm6TBrO/H7yEypIIpT2IsEJU
	 heFSB5LktXVCEpUa7ohcBMYiuEaHMbRG5qtp+8zrZa20sVaq80Krh1A1S1q0DQ4bn2hwj
	 Z3KDplCafU+P7YAwv07kwzvAQPNc1fxjnTWS2buQvxZ+7D3yMc2YDMbNayyjDVt8stg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797729528;
	bh=P/RqgMD/mS1PeF7rq91waMz1H4oiY001XXB9l/LWVbs=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=ewIfWghwJcVPHxca835tJ0L4x2AJATn3R74euC9yOlpp9SST360qEiqxfa8B1eJqp
	 juXIQNWBOcY2KEoL/pFeqeTQocFe0HNBayrJReEuc3dPes2dERLf5Swp1hGJpwzEwS
	 axMOZmHailrrlu5QcorORwy+9+pas9OlV7RFIx11lj5oCm650h/aw7co94IdUYyJ4N
	 GB8sVPrLbLcuSgFKCACrHxiiVV1pXUhH/Fw3Mi2WrH8cLfTkEtsqItggMAlT038Qvy
	 vnZtrqzrV5w6J1Cyo6aUdm32wkQ2NGw2LzO7IqtzCWbzMaKdDtQVt3ub4Y2knNGwxj
	 4UZ4U7u5AqOkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7468581296;
	Sun, 20 Dec 2026 01:18:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C045E4E
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 01:18:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3D5AF4008D
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 01:18:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OFbQ8niu86LW for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 01:18:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EF37740073
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EF37740073
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 01:18:43 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id CA6CB2C8246C;
 Sun, 20 Dec 2026 02:18:40 +0100 (CET)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 20 Dec 2026 02:18:29 +0100
Message-ID: <20261220011832.252127-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <151b07749f28c873b269136803b7e3933fe9b2f1.1797694348.git.giulio.benetti@benettiengineering.com>
References: <151b07749f28c873b269136803b7e3933fe9b2f1.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3 01/15] package/tcl: fix build when
 libxcrypt is installed first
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

On 12/19/26 16:32, Giulio Benetti wrote:
> tclZipfs.c includes the crypt.h of the bundled minizip, but the host
> include directory comes first in the include path. If host-libxcrypt has
> already been built, its crypt.h is used instead and the build fails:
>
> tclZipfs.c:3120:50: error: implicit declaration of function 'zencode' [-Wimplicit-function-declaration]
>
> or, with GCC < 14, where this is only a warning:
>
> ld: libtcl9.0.so: undefined reference to `zdecode'
>
> Add a patch to search the minizip directory first.
>
> This happens since the bump to version 9.0.3 in commit b89464211f.
>
> Fixes:
> https://autobuild.buildroot.org/results/d86/d86bbadfd7d2f1db81f73c02223ea31f504e22ab/
>
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

I changed the Upstream tag to point to the now merged patch (or however fossil
calls that).

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
