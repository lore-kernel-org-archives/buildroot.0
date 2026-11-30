Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65937606A327
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=de4hWgR4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=l3RfUukc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3255260690;
	Mon, 30 Nov 2026 09:38:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L_OeTLqLjMLG; Mon, 30 Nov 2026 09:38:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 56F91605F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796031483;
	b=NvpEcXADbdghqhQurMx8c/cClg3DXaiqc//UcpK/vFw0F33QkxFA0XG5rDH8Ensbb80Z
	 pqc/xslMgfCVR5l7QWf8RJe+E2vTYrpkfSvs2tdxZOHUnfBxeVNM3mQSM8I6REiqoz6NP
	 4VF5Jwj+xUKDWP5u9EuEz7FbEmcodSC/UstNvjC6JoaxSp+v8VZsLvzuj/VIlFoEWaRde
	 z3+xUPHMB0XateKUxUAtEUFSOhIz7Df6TjFt2bp6LLvbya9odVzqz6BOqortjLtZD+wc3
	 EfzgCNlqCKZRsv6As5PFI8APFOEWmsg5rQDZLXt1Wa6HEOdLLskXmszfsjHtkQ0anPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796031483;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Date:Message-ID:User-Agent:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=IDCCHChrRwbFM2BGpdtbbmCmcm18VhuUjW3l2hKq+Do=;
	b=XbvXJpPqyv49TMNqzi97BQWPgsIU8MTnpEscSbjwo2eD+SpDeqvyqHiCdBDGoQWVv92D
	 GsZTxzvUiYur7+iAxpzcnV34J/6sejFjWQYsSRvq1lXtxceq0hgiLt8d5hGr4KcFx4oKd
	 L3QiTYqiQvuMWVVKeP5s1U3Uem8mFdMkviZDgH/nJLgQ498qX4KE3Wd7NYyG4W6IKx4Ue
	 kIs6TG9Y6sg8783kzeJJQk+lmpbxqPBr6FpnAFV9mz1sPYtF04MQIdE7X9xvuTnW+Omwj
	 dP79T1fsdRg8/ZlHCB56VCVy7B1+oUn/OqsnyhswwNLA4jmfENlZBRGYoQIYfqRJ6LQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=l3RfUukc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796031483;
	bh=IDCCHChrRwbFM2BGpdtbbmCmcm18VhuUjW3l2hKq+Do=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=de4hWgR4tM1hWSit1M6Ra41wIabFYdr/S7/lMLxsWXTgRd+R7DtWPrIpA8yMHq6A7
	 9r8lhCbItSbzmsUR6b4u0f+GdbP2Gm/dd3gx7eWxsr0wG+n08Cemh+w0l1vqhA4UkX
	 jGaRWWoZgtlcKrRqmN58fMXNJR4hX3QC8GWUBMYz2UDMV9Fb8hVlkUWoc3a6sankyr
	 uV5S5FJUdsJmmAcRZ8d7m8Po9adrU28CN1YXaZWVjeux5k9uF5UNUuKwcWlK+hVq98
	 SWSeytZm7FvtfRoBEMZV4vFPOphAfiFX5EUEv5X7o5vD+GP694T1kY0xDlgccb7nPJ
	 W5u/XzhjbKXkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 56F91605F0;
	Mon, 30 Nov 2026 09:38:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 91DCC472
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:38:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 804C8605DA
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:38:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 24bc53fOd3XS for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:38:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A943E605F0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=l3RfUukc
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A943E605F0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:37:59 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=l3RfUukcORyFsGl1RbffRxSfwL5ZFWsM9fZCH9kcoQOllvGgrPJdZQ1/ccXt1dHo+vsi3iAweR/bRBvOLumBM7T9i2+Y/JtJltzdxSi4FB6kVcI4Xjc6My5Y4obTIIAyR556u3h+eqXpkfKACNz4pu6GzYW+2g7/trOR6Tz7T2nrTlYBryVaMJ8tHLoAfa9k5Zlqwpv4c0ZoCZj4XVns0OH8FzdcHfRqAuhnwAEd9zn+qo1rTonn/0BjOqgWRCZcZgz2GIhrvuuz0/nQKb/0QyvBuEPyuxPnj7b4O8aAk3hRSABDbvmDZFamEMCb0CgWY+ba4cl18QKgYkh2asrNAg==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=nA5FhAaJ44Z3Um+caouPP/eG5ZlqWTafUGoGhwfx2Ug=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -652848938
 for <buildroot@buildroot.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 30 Nov 2026 09:37:56 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xXxpb-00000002dhc-1i1N
 for buildroot@buildroot.org; Mon, 30 Nov 2026 10:37:55 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 10:37:55 +0100
Message-ID: <87ecc23bik.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] Buildroot 2026.11-rc3 released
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Buildroot 2026.11-rc3 is released - Go download it at:

https://buildroot.net/downloads/buildroot-2026.11-rc3.tar.gz

or

https://buildroot.net/downloads/buildroot-2026.11-rc3.tar.xz

Or get it from Git:

https://gitlab.com/buildroot.org/buildroot.git (2026.11-rc3 tag)

Another week, another release candidate. For details, see the CHANGES
file:

https://gitlab.com/buildroot.org/buildroot/-/blob/2026.11-rc3/CHANGES

Please give it a spin and report any problems to the mailing list or
bug tracker. Many thanks to the people contributing to this release:

git shortlog -sn 2026.11-rc2..

    10  Bernd Kuhls
     7  Angelo Compagnucci
     7  Shubham Chakraborty
     6  Giulio Benetti
     4  Fiona Klute (othermo GmbH)
     4  Yann E. MORIN
     3  Peter Korsgaard
     2  Dario Binacchi
     2  Frank Vanbever
     2  Marcus Hoffmann
     2  Yegor Yefremov
     1  Adam Duskett
     1  Alexander Shirokov
     1  Andreas Ziegler
     1  Fiona Klute
     1  Waldemar Brodkorb

And expect the final 2026.11 release later this week.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
