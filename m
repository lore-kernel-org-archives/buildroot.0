Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12174606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Xui9MZfi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JfDy5aQI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DAD0F403E0;
	Thu, 10 Dec 2026 15:38:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id woPRETfChWp3; Thu, 10 Dec 2026 15:38:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1CAB740340
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796917090;
	b=LxhO1E10TBuk64ymg78uVn1lO0d2RkaAc5QeJkKtoSgXpjk/x+UIuVDzAThji6tdM4kf
	 qYj8JW6bAYVOYNtozEZ7at9ODnVaPZcGo8a/TDAP0eXJPXamOBS/KLce0wHadIO9HIBfW
	 MF9TfxVGwtvhSLKL61lp1MxI5bbv1TobK1cfxPfTyWT0wSPGmy/qpJf7PaKf5e0NgOeTb
	 XVvuZxdt1qzOn9m28gFmqz4tpBver2yCFndejRy+tzYs3v2VgBsz6y48jk4Nge3cZei5F
	 w4iJ5/VExM6YBj7qGe1lbEfxmf6fWDbEf+eoo8g04TO7w3eTqpUDl1GhVGxInZnv06Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796917090;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=xZll88tRtrACP+C+0gn/JP52QsDNTpnHDwGFd9z8Njc=;
	b=DZQPH/hcyHbl5TyyP5te2n198qmxLRjwMbIce1IDQ94o/jzlcVpv8I/0tXUVT9rSfnc/
	 S7EaY1Q0as+49uU5Rpe8hNUAEV36opfeeblHNaCWRiPdN3SKkrLFyf2gcgA+2XWM6XONh
	 VqV418j4ARX8cxxzN0ZP2LklPTfGQkSS30S1olJJ9/4f6/hjg7Yt2SIfGe6Q2lUS7rtt+
	 046HrKv+cb11w9RiXYUaeEpCfrn8BcGmg1WOn4umygAyn9q1mOR01c7GxXMEdz5UjLnfh
	 lnKt+FXJN7x4cGfZNa6Q9yDNT3XOkqOqSx0EP+tFzidFBqlm/q1GcuBlMb1giYhGayg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JfDy5aQI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796917090;
	bh=xZll88tRtrACP+C+0gn/JP52QsDNTpnHDwGFd9z8Njc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Xui9MZfi+xcl7iB3YrVVYM6bAZjPgEQ/MY8O5rx8jlCsftTWRunQedZ6/qo0Il2pT
	 kiYgYpWIk76VdaW++Sa13ZpU+KqwBvTwtMub2Ne3S2rkel/+jcoJm03otYdESa2+Gv
	 dHF7UNDh2sxTJC1VgezMJahoEH5ckJRJ1F6z75hnk4zX1WGE/Bnav4O67twDW4c16M
	 Kzn/cmlN9wGuPQnMAiGFbXw0ypGkUcunqC7EUYabnFPwmYuYCXa0nd+mlU2+XBQxG9
	 Wu2Z83lcXCylrDLfAfMybexx119BEsZg2qQd4czJv1TFmP9d0cAsAx2qzP69PsxO0s
	 9fdMY334zuPPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1CAB740340;
	Thu, 10 Dec 2026 15:38:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C640778
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:38:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6E3E34012F
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:38:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xpA30N4QaDH0 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:38:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 60E2640B45
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=JfDy5aQI
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 60E2640B45
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:38:06 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bgDcxdzFx6VShbgDcxXomG; Thu, 10 Dec 2026 16:38:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796917084; bh=SG0SEBGjQ7xOP4OBZzu52tKq+sC9/aL5IS2qwzTNEYw=;
 h=From:To:Subject:Date:MIME-Version;
 b=JfDy5aQI1/9DQv84nA0045ApB+BY8VxovRg8NYcHNiswxbZKC1nTf7QAhbxbox9c7
 onNucSv+4nFSurXJcdYBNqTHNcGen2jNM5Mj2/zad6fbp9PYzI1juvy55WZpQgske0
 xeyhCa26f0OHC0bpNLgbXYMjC6by8LBGCEXpnmovl3vl1v28Rqsyoy4NNr710L17Eq
 OWONqQ6UwbniMDgFK+Sol9eCqui4A7m39QkUO3U7mIHOqCJCDrjaywN6YQOds9DTMK
 w+OdJCdQ4pO6USXCbYDuNE6Fb7Vdel4Hj6+7fI6bW0e91gljFN1z9dDeO1IuX7HjZF
 VA4zaoLqRpc6A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, bernd.kuhls@t-online.de,
 thomas.devoogdt@barco.com, thomas.petazzoni@bootlin.com
Date: Thu, 10 Dec 2026 16:38:02 +0100
Message-ID: <20261210153804.145379-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260103110731.2325676-1-thomas@devoogdt.com>
References: <20260103110731.2325676-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKOKFiris9VT/aeMu1mGF/liUsikF3/ed/B0AY2BtstWrMZMwua956hhNlWomf03/O0yQyvW2To9VgMhWRpiAHxVnGXznz+rzDhaHQFiaeumB0alYmof
 W7BweouIoZbfrDoN/MOGlnWsP03rjCuqrramnTdcHqQSEAJF5SzoBSFW8xPkVMpuqOh1x0FfgC1tTVg6jTqfUI7geAN2F1WjzLVbjhgXqRFsPhc0R4MvFa5a
 uE1gxT5ILLVpwi4GdEYXIqZeTiAAW5M9mKOr0NN1yVymK65bSyC5+j97PePIWC4VJ2eBsRGf5cqxemp7LFBkus9RBVamssX4JV/6R73FIeGDHhryprZE4RrY
 3FUMP/f2vb693oD3jwNqp0xxsV9qgA==
Subject: Re: [Buildroot] [PATCH v2] package/icu: disable icu-config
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

Hi Thomas,

On 03/01/26, Thomas Devoogdt wrote:
> Subject: [PATCH v2] package/icu: disable icu-config

Since only HOST_ICU_CONF_OPTS is touched, and the target icu-config is
still needed (package/raptor and package/cppcms call
$(STAGING_DIR)/usr/bin/icu-config), please make the title say so, i.e.:

  package/icu: disable icu-config for host-icu

> Seen while using BR2_PER_PACKAGE_DIRECTORIES (parallel package building).
> The exact reproduction steps are unclear.
[...]
> 2025-10-25T00:09:10 make[2]: Leaving directory '/home/thomas/buildroot/build/output/build/host-icu-73-2/source'

The log is from ICU 73.2, while master is now at 78.2. I couldn't
reproduce it with 78.2: inside utils/docker-run, with
BR2_PER_PACKAGE_DIRECTORIES=y, I removed config/icu-config.1 and ran
"make host-icu-reinstall" 30 times, on master and with your patch,
without a single failure. If you can still reproduce it with 78.2, it
would be nice to say so in the commit log.

That said, the patch removes the problem by construction: with
--disable-icu-config, MANX_FILES is empty, so install-manx no longer
installs config/icu-config.1. I've checked that the option still exists
in 78.2, and that nothing in the tree uses $(HOST_DIR)/bin/icu-config.

> +	--disable-layout \
> +	--disable-icu-config

Build-tested inside utils/docker-run (Buildroot reference image):
- x86_64 glibc, per-package directories, icu + raptor: host-icu no
  longer installs bin/icu-config nor share/man/man1/icu-config.1, the
  staging icu-config is still there, and raptor still links against
  libicuuc.so.78.
- utils/test-pkg -p icu: 4 OK, 2 skipped, 0 failed.

With the title updated:

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
