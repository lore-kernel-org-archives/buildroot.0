Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC90606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e2rYfkGG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DDZLDQs7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1E35260AFB;
	Tue, 22 Dec 2026 18:54:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MYhCUSie4Zjn; Tue, 22 Dec 2026 18:54:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3DD1F60AEE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965697;
	b=AwmimRw5FtaBSE3nP/nV+3zQraNMM8bBISL58VWetZjHKjAWCHqRxBitZ5adISa2bUf/
	 OB4kW/Ccdfv6Ebhp6eDoMGnY0ruvV8burIk4JsXPRvag+5CephPmkZdjqTmjXU+K6BvKw
	 9vpQ/l6In8iSc7RlqSj/fbLR8xbCMHh+6bJyZ24S0cZ8dmvqnbZHl5td26ZdaHUm7mVPf
	 fr8Ro4xHWyJKybBJOz6ybJndCumtFlFeW+rpxDRwKL/jLsA2nHt6KslHEWEDM1AOiVWi8
	 E3lSQ7RglJR1796XD6qB207x3hMvSWQ+FX4DlXBEBtmt2REGCuGRUu9XE7ojmcvZZKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965697;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=PFW8KDD+ubHZEgLM+vsZuF2LctEkFX8andcdSYNopyA=;
	b=Ra+trEEdlWCnWccIjxJLcVluYg7Da93CTjo2du3TwwyPhngzp4LKXLZm/mazaA8mi9fo
	 MxI1ETwk7/kennUsCK0YYC2EBXh6eBWwqf9x7olo3fsG9mBaPxY7bsahQpX7AhYjMgvKa
	 Ec4GthQjAAY5Qlok3a3up70Ak0RjD/DHYEX2yvtzKi9BE4UO+oAQ91bwMsfqZfp4sCs5x
	 CpfDHOorKFFDm1X8wt+HB32GqXQ/TrV7l/ephDAWf5ShXd9TzEHFs3bqgWcn3zHRT0B/v
	 emDV+RuLoubI9HjIajEXZWgJrC4u5qRQ/Ftlyu6AVShofzJyEppkrEUqRaciupyktZg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965697;
	bh=PFW8KDD+ubHZEgLM+vsZuF2LctEkFX8andcdSYNopyA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e2rYfkGGA5erKOT6lWRtVdIbBuPRC71ZCQTmZsjii6JPKEwXv6/+hpyvpj93ZekqV
	 f1f6H7IydBBh906X1x/lWt79TNKTr+b1hgRhgABTOJnxgE4RTHGP5wFouwLqQbDjS6
	 v9ZlGjONwZJxYVRJPk8MCpgH+ZUjOSA2Ae0ZP0YznIDq/nABPjLJ6EB2XAEkvK/NFG
	 JfdLDkMDd6aqSrfe5LQiGl+w14dsfhizbu3cwBJO9fL8zXFapXCgqSWQBLYUdCZXYa
	 w7F6PGAcyHOe42cmYzzCb1WvGw6zQmxqEOFmi/8uJGSCu6yyoV+JcvYGfvoa0YcW8Z
	 AnLEZibby5GTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3DD1F60AEE;
	Tue, 22 Dec 2026 18:54:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2EB6A352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 203E140198
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MhA3xx3IScMH for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 23B9540098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=DDZLDQs7
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 23B9540098
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:52 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g50exQnbfW4Wdg50exeVwX; Tue, 22 Dec 2026 19:54:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965692; bh=9gAXuEyRrcev2dGikG65ma/qdi05JUJgKA921YsGoU4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=DDZLDQs7qwjRRhRxNVi4p2cTfJWo7d8ZBkWt9nLCtsw+6fUzuTx68ZO9E92cP+R+3
 PZAUBvd4yfrH66Yq1wCtnGE0Xs5PNCdYq/DSOzUKHZgVdnmcJeAUBmyC/vDB+jgZdF
 pW3uGzu6PsNChlioXDM251a7rAPd4TYgMa1bsh7YhCzjt44vPUYotFcHHHzyj/nEl1
 kLJWW+3tcj0T+f64MbCDeqrwGHVjJmEzt0d1z5+8V8Uvt3MCtprq5yyF/7kM6+VZib
 77VefFLqg1/49dZOE4FEJVAc/1jh3t/OGSYGjufJI721g1ReJhgT8So7gGGa//IZXB
 rB58EWQgYAQEw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:52 +0100
Message-ID: <179796563124.3605261.9930342697930173411@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260309070741.34152-2-chakrabortyshubham66@gmail.com>
References: <20260309070741.34152-1-chakrabortyshubham66@gmail.com>
 <20260309070741.34152-2-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOnT7YT9Y/Mjj+o63WmYaAGKw1Seqn+WfLnR5guvcT8lcdQdJ6NsTUMq+FmHE+3aMGBZIIwJPA/lPWdTAv0DBFXe5bAtylxm07bbK5s07CIEWrEIY/zZ
 zqRm5vBrgGPDUJ+5+qAEBXoDB0wvw+fwvXj0O0uBSIYY+bzFfQHn4As/gnJ+sWEQRVaqAsHLMEX8KjPqneGvHk0f73bVHw6QcDOmmGK650t2Yh1q8H0UAGkm
 1/LRFlAlpq9JpuNdyloi59gSZf9YFxLtzqjSH/RApBw=
Subject: Re: [Buildroot] [PATCH v2 2/2] DEVELOPERS: add Shubham Chakraborty
 as maintainer of package/which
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

> +N:	Shubham Chakraborty <chakrabortyshubham66@gmail.com>
> +F:	package/which/

Your entry is already in DEVELOPERS on master. Could you rebase and add
just the F: line between package/unrar/ and package/xterm/? I tried that
locally and utils/get-developers -f package/which/which.mk returned your
address.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
