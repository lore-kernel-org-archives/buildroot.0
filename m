Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22056606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iBnfuwt0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=b5P2LUyW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B4EF1411F1;
	Sat, 19 Dec 2026 10:26:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rHJ_IRuC1-OC; Sat, 19 Dec 2026 10:26:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4830B411E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797675990;
	b=Vg0V2iLMPtI3JLkGA+3b1NR1ugRDO0S4Rh9nOS4WD3h17KdtOuC5aVdrE3DNC5weE/Kx
	 jJPrLwbSVvPGjqCpbvkvxF6RyjHVR+43yAuP8n1+lbVvF6hVjxN87Bdtqb2+LYAtBYdg7
	 Udv8hFDOWq8NUPiRtN+4maxG+N5dDBg20vXkBZuTLb9TQknQIKhUi7ZYYpc2u9MdnaSeQ
	 51vlrfAzINQzoP4WzNMrPqDMQsG3qzhegDfgZBzjPbRrhlYskmZw/gdvDPxvbIdRgUGQO
	 OSIU1n95StElx5rtdWT82rZT9tSCiETNQvcKM83t68Uai/NHqUjcUAnCxXjS+MITTVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797675990;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=JrFwYy4ypiDRUpjKpwZUeTmiSPhIX9CUeXJtExxxCYA=;
	b=TvqzpbJiufNzyqESu5nGWpieE9+X/Zs2rjZhftItq9L1IO4FJCB72IwVsJYq5azYiZjW
	 Teb+aey+kAPFOW47+45Lpvl48aEsvPqmeru0OEwhyqdH8AJFfIiE4WeWLlzCdGHqqexLT
	 qnZAJc1hQ0Nr/LNC2AhDhJTQ2RSyXsFBYDje3QMyS8G2LiT3ClBP6/DqGY7amIN559S3V
	 qSgbUc2COe7wLOK/gaAZfmRLovRx5k4sDJeww1emH6rIld491pbGN4jRMKYO3+2cVCqn0
	 4nXe63xYypxy222pkiFJc1newZm2pTBSpacqrKdjRUTCMpmThBEdekOcOfH/86bhsHA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797675990;
	bh=JrFwYy4ypiDRUpjKpwZUeTmiSPhIX9CUeXJtExxxCYA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iBnfuwt0kI6ugoVoZ7OpbdzTMhpZMWA+pKpsl0Vn33p2fddAvFw+Gg6mt5nPl/vp5
	 YlerCVexFHjzEla+M8gz/0NiewpRB7cQyirgdoRr4ldekjcunuIGLdZOXyG4WmhpWZ
	 4d3K3Gp+vf5T1312uu8/u07/tPSYipHzQJ+6S9Z9oxd7uAgYBIlVSR/fp7kMrKRaZm
	 Tz/Z4zTfXQLs1NAFZMUOY4djsa70rQ5K9Ofj5D1IlFpaFS5RQ3UYFdhJoxOSBoQCGV
	 0M7SbdCWNdBnR6DiMgOWGAmPZ9ofqTHXFod9j8C6m2sBzvUP1E7gESBpMFvuB42T7i
	 zepzZSiwSC6zw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4830B411E1;
	Sat, 19 Dec 2026 10:26:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B89321A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9F5606066B
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bJiFYiBKn1-0 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:26:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 86D576065D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=b5P2LUyW
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 86D576065D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:28 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erdxxsf79W4WderdyxMrxH; Sat, 19 Dec 2026 11:26:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797675986; bh=dDdE6MeZBXEg5uyy+jj0tkYxLQpDPxoIYgciZYITnUM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=b5P2LUyWvY7ojOHIvMQw+ZPENML3jImBqoNNPw/FZd4e/TJehZgUiHWB+yQJNtF8t
 sIp7Ss7uVKBDJ+Wp8ed3kJ1nQRRjI11lo3upi/xMeQO7+bmn3SBoB4Ahx/NzT24uVs
 1cIta+mmX2dbKJXV7+BmvDwTSe/It5jrWdN12GQWtIYmIyjM8vy/oWOXtcs8NzsGaz
 IbTrlJ3tqVdMxD9rwtUobGBb9HH+T4182kEIBzV+zztm+sYVYrmPcerPkkJJXQNb5k
 rJMsyIEr6zGPHMCJa2VmO/IJhCNi0hpMLfO5Whbu1H99TNM3PyWWuG4O3ZifLh5gg4
 owkdAf08MtHOA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 11:26:25 +0100
Message-ID: <20261219102625.365580-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260315064349.10601-1-chakrabortyshubham66@gmail.com>
References: <20260315064349.10601-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJCnIKejCfh6oTl+9giYcx9Tmssm3tCDXQl2OomvY9wL72o44gq82lA15httBGMsXxqMVEEWR9poN96RholQDLgwVqg+5RqYwsCs/gCluk8UYxrSxGUP
 xNywHvo2HGERjDTvPdmEE2pU58+EGJ5Bfdh5TrnlM9TSGItDe6X4KBO2dvF1WDfWhY/xi85t7yjujfMRLyVJskCGcwLsP+XIrCX9HDTLDrECrx1Av5/AgXZQ
 A/gO2ucSXv82wfSPsffQHcTFjhnZZRzANfU2eBY/dSQ=
Subject: Re: [Buildroot] [PATCH] ulogd: Bumped version to 4.0.9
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

On 15/03/2026, Shubham Chakraborty wrote:
> Subject: ulogd: Bumped version to 4.0.9

the version is 2.0.9, not 4.0.9, and the subject must follow the
usual form:

  package/ulogd: bump to version 2.0.9

> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>

The commit log is empty. Please add at least a link to the release
notes/changelog and mention the tarball switch from .tar.bz2 to
.tar.xz.

> -ULOGD_VERSION = 2.0.8
> +ULOGD_VERSION = 2.0.9

The hash matches the upstream .sha256sum file, but the bump does not
build. On current master (7f6f6680ee), bootlin-armv7-glibc,
BR2_PACKAGE_ULOGD=y:

  checking for libnetfilter_conntrack >= 1.1.0... no
  configure: error: Package requirements (libnetfilter_conntrack >= 1.1.0) were not met:
  Package 'libnetfilter_conntrack' has version '1.0.9', required version is '>= 1.1.0'

ulogd 2.0.9 requires libnetfilter_conntrack >= 1.1.0 while Buildroot
still has 1.0.9, so this needs to become a 2 patches series with the
libnetfilter_conntrack bump first (and its reverse dependencies
checked: conntrack-tools, dnsmasq, ...). Please also re-check the
other minimum versions in configure.ac and build test with
utils/test-pkg, adding the output to the commit log or after the ---.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
