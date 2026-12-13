Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08514606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MTlgylF0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D024C80D82;
	Sun, 13 Dec 2026 21:18:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E_mGm5ywwVBw; Sun, 13 Dec 2026 21:18:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1E1DC80D96
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196722;
	b=p+2vSP/YSSo1tlA/iYaaGZM08ASOZ2a9t3paMe6X0mr4/NYYG58CxaIksy/bjUnROecw
	 tBOQlf+vP+4Dh1/HiVW8l3YKbs/G1qmy/lhLvLjFujCIjfnsmfg/CbqGbPxvxIORx561G
	 ULwFSzn0GvRQh83lyEmzAqIayPAcyZNOW8J/e3rXJnNDuTyWtQa/ZDXYhkterOUZE9xap
	 0P/UU74G7+7t7G2QECFpZbraback1ag/zTMTit+14NjMhr4S1Yo3K+EdENpjPV/EegoKk
	 NVJj/1mtMU35AhOVknhDKpk9U80gglt0BUD8ZyyEcTtHpZ50vHRrGv0pBD/23InB3dQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196722;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=MHB23zJSe4nmlOrtXKHk/x8CXWDSgGOTfrkZVHsW+HxeUYaCGtabYCZFku5p4FbgVuwv
	 s715sY+n3mllCfo0ixiS/rudlaKU89GyQoj2o7qcGg8/2H943RFLVZ+i+lTR4tGB2mkH3
	 JJq6pjMu+H0ak7HUwcf2lw2ZN7J5p+ghAABHlLL2tj9znwXuRHmC3kwJwX4NATXcuDKOS
	 gXzjFsymDkMD83/4MR2q+7nCFCX4zRiM3+o02sJHv9yZ2N+OUmMVI/N55VitPBHv8Qr6T
	 NFstnx0Gbvdh/jaQHUbw7c2N4227kYDfZa1vnJ/bSFqMtqMPEr1cbfBdtSjzfimJvkQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196722;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MTlgylF0jJ5SWyhUCFPtSjHTZYFP0BiHDJ39eCDRpbSPMNBGrLOCPdcW4TDXQxH5a
	 x9C5b2QOHQuM0QrMkH+pyYF5bZM3zc7zC2xGRNPlG+fBifah9ambHF38SqeS2rMh57
	 eqbgW8pTS2mJbJsbPzdX/JH7imwJaN236SX3WJobOY2WDebUq7ev9uEYxF7h2zHY/f
	 xMI74CCyCJmDlm1xw0KOA3CL32g+XevyL4V9ZixsUgDmZZHRgr6DkSDvz8vgzsTJCP
	 W8FUiF6BNZ+E64bD9/GSj8jT9ikZdxe0co6qO8jKbcUhIOIsG1OXHHzoDDOm0Q0oDA
	 39ITq4V9i8Xjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E1DC80D96;
	Sun, 13 Dec 2026 21:18:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 13EE6111
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:18:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 11621406B0
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:18:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TAmH2Kfi0GYy for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:18:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 640964061A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 640964061A
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:18:40 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id BC984780316;
 Sun, 13 Dec 2026 22:18:37 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:18:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:18:37 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-5-james.hilliard1@gmail.com>
References: <20261210223840.3536640-5-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <992ed86b94e524a2e284d93dbbff9c04@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-cachetools: bump to version
 8.0.5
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
