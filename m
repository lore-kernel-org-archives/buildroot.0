Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B569B606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FZnwT0vG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8E2DD80E09;
	Sun, 13 Dec 2026 21:37:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BGk23wusAZ2p; Sun, 13 Dec 2026 21:37:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CD5D980E01
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197865;
	b=SDhefKkmu1aa7+TvMOjfkN6rVXt8Y6j0or2Wr1niQtci4PK4n6haVSAsM3LZf04tvwO4
	 CYJHdpLdVyRde6PcWu//oM8JoZdow9RL6SiVczMHz8kDl7XOoeaghV9NyGss2Y4K8zKQG
	 91Ws5hC3kDBBPs16h3b2Cm8qykodlv7lV8MnH9nD76HMpHDeDrGqve3/vfcta4Xm7Uxko
	 2tw1T7/4H+jHlSbboK+CUEh/1PwfiRgtd8vr5I4QdfnlrQzqMdI5EUTwd4Ncq65tUqymh
	 0uHNJRf48IYVefjwZXyLIdWSLKWnmOhDGM+yx1Z0yngnsXlQ9r3GwxnYyA32GEfc3SA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197865;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=aErjrjzsns55J53KELMDlgVm8hu0RJ6H22rpgMLtm5U=;
	b=fshjOqu6fB9r3k2ZfCNJaqkMA4lx2jzKOmuaKosqK1/OVLONw5ICsf1fyTUO8FtyQTjH
	 St+A+cfI/KP2caF0FKDGCnmhStaoyOXu06pvu92+htNO+2dDkMh9GKPaHgiLB9/j0Ifj0
	 Ho/FaE4DoqRRZQtXleRYr7BDCihHjSFnx1QAHKmpojCF91boBoqmJ2Pah3G+GhkuU70yF
	 gEYCJqO+NN+sKpZIJU55niqCE3ZVl0xNpUPc2Se9TMzDucDv6q80NWRdh9mXz7Qmj2IWT
	 v1EXM0/0Rl212ZPpg2WBcilCRfjUCsoaIybA9m71k4aeekklUhLVMWGBpd2zsEoZv5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197865;
	bh=aErjrjzsns55J53KELMDlgVm8hu0RJ6H22rpgMLtm5U=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=FZnwT0vGcF2cbNFMFljEe0BnT8fXWnm1eV/pLRO9ZBQzMRiHFG3qPmIGmne5Us8ey
	 71Q05Vv2HC4CV/I1vHB4kOpUYkWm8Bmdqc9gFr1ajFApLMzoMPMW8SC2j/zTIfykwa
	 gQZvmoDduIQYOMC1XrU9GTTGrsbitqPyyStVsGKfX7VzY9mArFDzqfbkAZkPbLgK7Z
	 jm3DMSHo+vJ4NlVZbzmJoZwei04GE0LSlCUTkZbhACqfTDWupQQR5xO/JBW+6/iC4J
	 v3K9HEmcWlNayy4moBAHaqlwxA9UWAl9aXzCR8cKqTNejl10A7muACQ1eC9TaxZ0IA
	 wNI25MgBuoHhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD5D980E01;
	Sun, 13 Dec 2026 21:37:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 82CAF364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:37:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 68773400BB
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:37:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4VSPAFuD9ySG for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:37:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7C25A40087
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7C25A40087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:37:43 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 7933978035B;
 Sun, 13 Dec 2026 22:37:40 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:37:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:37:40 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261211171130.3630445-2-james.hilliard1@gmail.com>
References: <20261211171130.3630445-2-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <affe3977aee07c492bda6291605cb6bb@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-libconfig: bump to version
 0.2.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/2026 18:11, James Hilliard wrote:
> Search the staging sysroot for Boost.Python and update the fallback
> library name to match the target Python version.
> 
> Use the three-clause BSD text now provided in debian/copyright:
> https://github.com/cnangel/python-libconfig/commit/83cb4c72ff6f1f397057555d3d62025955afd180
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
