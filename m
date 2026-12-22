Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42923606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GDL8ia3A;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HgytBQPp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1901460A37;
	Tue, 22 Dec 2026 17:06:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZANdmsPDnXZj; Tue, 22 Dec 2026 17:06:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AB39E6087B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797959202;
	b=X0tbg0n9flRTMbwTNFBPq5pNvNJW/1wgsQKPXiRTGLd7GEBkMo77tEyLvwG1NKmvSahp
	 4QNxgfX9RQZZmoGUqxUyV6a/eHu9NLiGI1PZjtNbNGJvpgDHI6Vm+ISNbbu8seYxKuDfu
	 hzKBRRMbtibGTBdFc4dITK50o9JH6Doy6Mu0Yaf8nbG9f+VkcuUfDzqqPhWqecZcXYUB0
	 amqcx1a5415Bxb7sv6L60gG3L1s8waqhPT7TVLRKviAHXaA0g/c1AaIUAhIDefSigYXdO
	 JuQxMYBUn97aoID9GbYYkIVmW+fktTkarIar42gpXtz3bgsAe9bHaLyiUNvSRB1yuRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797959202;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=AVcgqqm4vOPqVSXCuTO39+3X+76YRhpyj34eA4q75tw=;
	b=BWudWJ5JdBFsUV8iZj7mCXw4sKL1x99AumYectQwns6uJarBnRo2wW63klFIUxYhuf9Z
	 l7LKBEdXw+m+DJ7gbn1HdkPif4iKc0+wUWxsqMJ/3mJF9dg2zuoU/VNbYkG37JQ3+4h6b
	 LcTDDe2ZyQuGg1v63d3KAOVV4vJYlCNNkvy36FNTOWYx4Wz+LucwGbSyDPbGF1GCUUt3a
	 44zTNonlaAtoBPaOo14MuPlt/gmYpXDL2oJUkth8sVguC0CioyCsI6JLCTyRUZwnrkg3U
	 dOdiyEZVJTxKyjv26d7S8klEKjKCuS712vnAS2Rx5FpEowtcPVCsY8C4I1mysmdLQ5A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797959202;
	bh=AVcgqqm4vOPqVSXCuTO39+3X+76YRhpyj34eA4q75tw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GDL8ia3ASbKWiQyHjfopivh2gLpLFXpJOLQvVCubmS+HXusQet+kfKcp33tsCN7qv
	 o5zpVHVf1Mug5A8lsU7eERrgBr5IvA48qhrqmunGb9DSY34f+oqSY4QvkYj+cAUp+e
	 XOAVCLtPrjxVbk4kwCnJZxAWNaXPFA4rhSgEYutGh9Gm1QwHGf9oWp9BXZ34lpxnM7
	 syRy+B8rhv2EOuexIgZy/aXwLFHtzXAoR1TMibdKteypebVjt4RP4A7IB1KoZoSaR1
	 mvm2WTAWd0QAOhkpyrDQc58ooU4xg1nq4hbOeO/bYugNCOqmSLISZXdLH5c418K+PV
	 hEV0Tyu6qPzJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AB39E6087B;
	Tue, 22 Dec 2026 17:06:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B1133105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:06:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AD8B780960
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:06:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kdTWr3l-p0he for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:06:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 319B680881
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=HgytBQPp
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 319B680881
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:06:35 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3JpxPvL4W4Wdg3Jpxe4So; Tue, 22 Dec 2026 18:06:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797959193; bh=sWEc4igFzb0M6JSQ3K98IOjbs89eaDb8UxFAGO2uMQU=;
 h=From:To:Subject:Date:MIME-Version;
 b=HgytBQPpd2bY41bop159SB/L1ejCRkLFKDb5Kn6GUbbn2Uwwped3mHV+8S5GsiPk8
 ZjIp5eC5EtV1BfzM+8fckpt1tIWr8qJoRhhFcOfdCQBkoQ4J5f8m9smod57DZVI6LS
 sz19XpHrOaLNgTiCR8s2+FeZbHJ5/wuFSkAvfhPoIbbyQdpBkA/nmnHnVPR2Jg5OkX
 kzC3OuMuCMLJ7qy5dNhpEwLqVE7+abePP3M1gtnlAMNvrCrYdTTd5mijtqehUhpAsM
 y317KMkjKALTF1F4y0MSAMIFhh1bzHz/eDSldj83OjZhwxOKw69bHYoiTSz5MsLYXj
 ZYHHw/RZY1FEg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
	Daniel Sangue <daniel.sangue@sangue.ch>
Date: Tue, 22 Dec 2026 18:06:33 +0100
Message-ID: <20261222170633.323279-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144236.3354388-1-yegorslists@googlemail.com>
References: <20261208144236.3354388-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN7JlRGyDB1nAUuPzxoSkoCIyYQ5xsR2090YN+HlHpDKXAAVcNKf9P75WbxZ1P3SH5OhX/GR2sQfDSg2+Sd5jLe7+7Kc/jkMWS0xihnTc+e3K/fjID8H
 bQXhFGXW/g2UGl8sRG8bq909EbkvrHKb2e7Kb+Pxq0EzfIW5Djg2dIgx/wBP+reQBcd1lGkumPKHDjPPVC1WiWMj7QI7yjwHKWKlz+odaIHNshg8iFi+e9vM
 5e9yaCdrJwREQYyNTHAuqlFE5iIqO2p7JJOwGGfvih/F9qKEDvELbL5j1Yzy7FRb
Subject: Re: [Buildroot] [PATCH] package/libftdi1: fix python bindings on
 32-bit targets with CMake >= 4.1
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

Hi Yegor,

On 08/12/2026, Yegor Yefremov wrote:
> Since CMake 4.1 (policy CMP0190), when
> cross-compiling, FindPython then expects an interpreter for the target
> architecture and rejects the host one, whose pointer size doesn't match
> CMAKE_SIZEOF_VOID_P.

I reproduced the failure with CMake 4.4.4 on master (b13b064aaa),
using bootlin-armv7-glibc on x86_64 with Python 3.15.3. With your
patch CMake picks up host/bin/python3 and the Python headers and
library from the ARM sysroot. The build installs ftdi1.py and a
32-bit ARM _pyftdi1.so in /usr/lib/python3.15/site-packages.

One detail about the version range. The same configuration builds
fine without the patch with both CMake 3.25.1 and 4.2.3.

libftdi requests CMake 3.15 and leaves CMP0190 unset. In CMake 4.2.3
and 4.3.4, FindPython/Support.cmake sets _Python3_CROSSCOMPILING
only with CMP0190 set to NEW. In 4.4.4 the combined Interpreter
and Development lookup sets it even with the OLD behaviour, which
triggers the pointer size check here.

Could you drop ">= 4.1" from the subject and the .mk comment and
qualify the statement about 2026.05? A host running CMake 4.4 can
expose the issue on an older branch too. The version Buildroot
packages alone doesn't tell us which CMake was used.

The workaround looks good to me.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
