Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196FA606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BLPCO3o0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OKL1oHgN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E858580EC6;
	Tue, 22 Dec 2026 18:39:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m63NfXredWEl; Tue, 22 Dec 2026 18:39:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 16CDE80E67
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964774;
	b=JE3xWvqoVohUwAYMhJKTeEF+xuGryHgea/WpEpDAh6GbI/kB5tobqytR9c+UU0acMPZP
	 9ynh18EgidwqM1GUsaL5R8e1EGvtZEQ0sbUpZJoupD3hVMPGc/a18f6Mntu1zHoZtdPFz
	 ElltcJd49vO2RuT35Xp6uPLfuouqMMlQcE9v7gDQ2+z6eryDmem4sUWjlWVYD1/pe52Id
	 QoNoDzxolGOUBecbdJORMCRcXMk2W88JSfnvGmVNy5LF/FykIN/StFKf5ApHIUQk2PfHs
	 mvwVVxJDLVKHNM+q/0K8Fsiouz97U8Lj+yZvudACexr/Czdl12szm8w7pb8h/k6zZFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964774;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=UA+P+pmieeckGhUwlAPxtz7LPvZDI0//io6iLzVehq8=;
	b=lUGmUAPJZyTEt6Uw9YQaqfzrnpP0dtq+RjaLSffEhQcuyt2ocbJJZ3YlHN6OkZH+6+Cm
	 s3v17+BAQwjowCzgqAIuQccmg50rU/6P9FNiTULndKQCP+tGsZJus9Z8c0M/7knChqB/y
	 J6/VVKflZ3CkND9jxpiEcuOF7kpQSXEAv0QL3KEZIYxcME+V8KMIaXo80NR6xcYvgbfJi
	 TA8C2HJ1eqoMUdGjXcWCHYNSscmR3hY+UX9vdsp7jWERza0SHx9AfMLMiFn0WRRefzmgt
	 BTr59ppXSIuffWbYvrKr9jXIVtdPgMeXI68tyEZhVfZocpm2VezA7VP1ru6+6LMuDCw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964774;
	bh=UA+P+pmieeckGhUwlAPxtz7LPvZDI0//io6iLzVehq8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BLPCO3o06TNzQ8tGlku/sKlDPyq6ffINju0zCDj2NwNCoNOfkkrBZsFsBeOi3YlLy
	 UNUwwSJ0ifLykY30JDnfLFjLBV+0ua7lB5K4r/in6z1+6Wev2KRueQws+z92xR6nkc
	 U377yn4igPCveqN7XDxh61dcFETnr8WKAOsuQWcyikcno4Iniiam5bn0gQGPAV8Afa
	 lwGFvzzms+RPAKffBRWM6XYEg2olDbM7I6XyA6Eb064fNcV32XUT+BA6/ENqtNyyQz
	 jN8XLNRHiZpXhtnSD2YYeNKLDebKD7zKtNWGKHwbLa2aY74IE9Agg4kiGDIB9KjwNa
	 Hw/etV8fEd2wg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 16CDE80E67;
	Tue, 22 Dec 2026 18:39:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ADB1E105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9420140635
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zhWI-pQb17eU for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:39:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC1CE40670
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OKL1oHgN
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AC1CE40670
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:30 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4lmxAWK783fQg4lmxTXNo; Tue, 22 Dec 2026 19:39:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964770; bh=LDG41t2QpbVOZaaEZSbN5VHqdEDem4EH2C0NMjDbZJs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OKL1oHgNXD2q6BlOFPHfJjkO8A63s2regAYSbQWD27LqqD1xIkcDyf6fXhrUjNwf+
 oUknDakgegSNVAVtWsz7GyRfjkMxLl8ZUjfjarIQEkeIstzTXTycbGa9c2pLzcd2LX
 oJyRwOK1RVApWSYjyFGFu3y6ByyOZAkKjQ7OOK7N47OJ1wtnptJMQFeYzLqfLNM6Rs
 Hk6NU6VB2yHZRRORGYrllVyeDYiB3i3Nfimq2gzN7QY6pBoXiLqHszeRRdqBbl5G9Q
 rnvJcL91AsPxxuf/h/O2HB/Wt9QthpNu5Fhcg+V9Uvepfdt6G2lQ6jpR6ijHTM391H
 pHtaMhHSkeHZQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:39:30 +0100
Message-ID: <179796467279.2252777.3610640407391283380@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222134652.702500-3-chakrabortyshubham66@gmail.com>
References: <20260315064349.10601-1-chakrabortyshubham66@gmail.com>
 <20261222134652.702500-1-chakrabortyshubham66@gmail.com>
 <20261222134652.702500-3-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNWAbh4cfp50t2DxgIkHn9M90t+45M+DpZFxMNaAEO4pmLiAf3j31fb2FAjC74gZafMgEtRCJvhuJR0Jvnub71Bk+MxmSO1n72xFP5X2L2ZqMnngs5rX
 eS4AcTJtw5OHX4Kjsv7AV/BZizgRMqUxZHsXT7LCh6H/1ofEWT5qrrBgu6Uo5q+NJnaIyqEA/VmGwIVljUpVS/Hplje91SA07CIn15baD6G3g0lpYIwkpeBC
 cBem/4G7Mdpa1mf9oYGvieLUhHi31uFBZOJ6t+DOYV4=
Subject: Re: [Buildroot] [PATCH v2 2/2] package/ulogd: bump to version 2.0.9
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

Hi Shubham,

> ulogd 2.0.9 needs libnetfilter_conntrack >= 1.1.0, which I bumped in
> the previous patch. Checked the other minimum versions in configure.ac
> and Buildroot already has them: libnfnetlink >= 1.0.2,
> libnetfilter_log >= 1.0.2, libmnl >= 1.0.5, libnetfilter_acct >= 1.0.3.

Thanks for addressing my feedback on v1. I applied both patches to
master (b13b064aaa) and repeated the ARMv7 glibc build that failed
with libnetfilter_conntrack 1.0.9. The configure check now passes,
and ulogd 2.0.9 builds and installs successfully.

I also tested x86-64 musl. On both targets I verified that the NFCT
input plugin was installed and links against libnetfilter_conntrack.so.3.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio Benetti
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
