Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C260606A31F
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 10:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TYn1vo8h;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=TU6o0EA+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 20EFF40F3A;
	Wed, 16 Dec 2026 10:01:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DgSi6quc3qYc; Wed, 16 Dec 2026 10:01:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D6EFC40EF6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797415281;
	b=llElnPA5ILx5hMq7TzirojWg6XM1/nzzJja6KG5PLgh90T5y9Bu/CkD0uwcmzy/VdXH+
	 +XSR67OXeVMgtq2YI9lpatlNHcEcu1nk4ccYBHf+4OqrtwDZMOihigTP0I95Qcevly3Q2
	 jW4joApmhJPG+2C09lbI84hN49ej7Ekbf9UcbBbhV4/fXnYhFbi6dsHR2RpLzTVa0Feeg
	 tCq+AKA9AP1RWUqXGEDLZJWcPcenY5sGQE8tCBfQQcFKqWbQlRdIDxzwyt3VFtDXagx/x
	 myJVnqwl68jNK1krhv6hMe/KYzL4/54CSmGnPsQk+dZcIUV9CN0Cx6k1T97gJfwUXDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797415281;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=yRYSPsbl8MXvmY/NBnxqQveEFPrI3joZ4PUxGi/xRxQ=;
	b=EqFy2RYY/SvkDqlS+lXOgKGUmibDNE4oJwhxM7fIWkVXkb0NQhi0BpG9OF6xO7uw+RmR
	 eimtYWWicPn9khJKES40dgp20TyHcEnefC9NZy5Y1dz2caABz14AFDwPvx25WySrxsy1A
	 6Ux89968kgwfY0OeKFub/p4Iw7TRNOy4KhhfQCX+tGz5yWuORM4xRZPZZVO2bjoz6ELYQ
	 MNyaLXkNV8m9UeIgFZQA5KtqfXzpmpyI4yF2IFGNc6UgD9e3nhu1PdoivIaHz34JDYVpS
	 +gfvN3Rj7OD6spimfIBTpEZgdjauGCaan/B99hJgtaKhgwa8aLwzBhWBHeCbKPu9dRw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797415280;
	bh=yRYSPsbl8MXvmY/NBnxqQveEFPrI3joZ4PUxGi/xRxQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TYn1vo8h610Chzmf9q21ZT0CPdAIEGdu8nfIcozyujD1grpPMXzboJs9bqQedRMwI
	 glFi4czJPR9R6jXWRpx7Fch+rNMSvw/V3rvdODyiD+XAq/Jyakp1hJCjrLJqodrwfa
	 yR+6flWhBADEKOnLE4WSjFie8j20CR3M0dwhzJv5PKlIt4eoWG7pkSckNvOUIeRbiy
	 8htBxjtrZB8zyG6tqwQumTEgJ07apeHGvOdIhxesD+n45ZXbZqrOYspzXXbo2D7Mtg
	 kMEQpg+X5rH15augrcZe3R9aIWoPilIltl/tIs///l9qBPSJTcgn1jHyUVTqCu9slm
	 6itEA1AWgFPGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D6EFC40EF6;
	Wed, 16 Dec 2026 10:01:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8BB204AB
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:01:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7D39540AB2
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:01:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sIXyla2uilOp for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 10:01:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3C9B5400F1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=TU6o0EA+
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3C9B5400F1
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:01:15 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=TU6o0EA+DRM2bq97bOgdHvZoeyKD4bcHiR1N2Fva39igNtC6fOimUg6frit8hRGsFHAdsrUN8RctamcXXN2623X5CALAEzne0sm0dSvMumrksit2N7WBrxr7D0kkLQperR6s3eY7JMQJcKi53O251Wux8lDzxy05MXuBevo/dfKWBx9NbNeC7iM+/dcxBpRThxIIVN3MGR/mkd6Trv5PhQ5uP7uSCF90JiI6t0W82ThL5cH5uMVnZUwVcBwBAlnF1lE6/ubLSn8V84Fenz4dMvImwIISZXMesQ9gQDdLT677vbxL4PckRQgZTPHsZHgYMIUny7E76KHQOGwX/YN8dg==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=E+JWlQOn5+xdtk3W93ggxcn9A2KjgJGcWprLrtKZ5O4=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 625443310; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 10:01:11 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xdlos-00000008Zu4-0u93;
 Wed, 16 Dec 2026 11:01:10 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Neal Frager <neal.frager@amd.com>
Cc: <buildroot@buildroot.org>,  <arnout@rnout.be>,
 <luca.ceresoli@bootlin.com>,  <thomas.petazzoni@bootlin.com>,
 <michal.simek@amd.com>,  <ju.o@free.fr>,  <brandon.maier@collins.com>,
 <romain.naour@smile.fr>,  <romain.naour@gmail.com>,
 <ibai.erkiaga-elorza@amd.com>
In-Reply-To: <20261215092107.1194159-1-neal.frager@amd.com> (Neal Frager's
 message of "Tue, 15 Dec 2026 09:21:05 +0000")
References: <20261215092107.1194159-1-neal.frager@amd.com>
Date: Wed, 16 Dec 2026 11:01:10 +0100
Message-ID: <87pkv1pms9.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2 1/3] boot/xilinx-scmi-server: new package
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Neal" == Neal Frager <neal.frager@amd.com> writes:

 > Xilinx Versal2 devices add a new SCMI server feature to the
 > arm-trusted-firmware. Add a package to download and extract the
 > Xilinx scmi-server sources to be built with the arm-trusted-firmware when
 > building for a Xilinx Versal2 device. Starting with release version
 > xilinx_v2026.2, u-boot will use this SCMI server by default, so it needs
 > to be included in the build.

 > More information about the scmi-server can be found here:
 > https://github.com/Xilinx/scmi-server/blob/main/README.md

So SCMI gets handled in TF-A on Versal2? How are requests from the
R-cores handled?

 > Signed-off-by: Neal Frager <neal.frager@amd.com>

Committed after adding a DEVELOPERS entry, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
