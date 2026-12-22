Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78CE606A339
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Xj+uXFhj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BmYTpiTv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B437660A3C;
	Tue, 22 Dec 2026 17:45:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GfOu4XsWb5K1; Tue, 22 Dec 2026 17:45:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EB1EB608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961531;
	b=iJRBQ8dHhlH9y6DSFn8WEBmyxg1rpGsRyV3CaYsUQLijUnWr3d0FTO/HPaVbJZojLzwD
	 uM2p8nhMY+uH0fhtYp4wsVwZewf4vv6nOQr6UXwzApsgRlOg8zq4m4VDbbHjimo7KhUhI
	 M7pTl7jTi3ybnqlbKp+7zNGf6fl4ENf3uMxtHsL5Y4OsCxV9tpUjScWcUlR88WqwPBwHq
	 kPkwTwY2HGONPcPq65PlfsBfDEmAWcmEzWLoeqQ9t6+D84VWUwzhKYvvIG7cP+qlEORoy
	 ojr4s9yRj/EDJJBw95TyvahSwmSHY2mKm7+ywvAqgg66fKFpVfc5RwcJoEpvc5g1kKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961531;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=7GgnkQHdhOBX/hLYDks21c9wwu/oiX79r0ZuE1aSiFY=;
	b=P8vtiKr2dl3OC9wwbWKVySOcpqLKDumIENeRcqR0D2E5GpFVVjwKUbH5+Ms1Me0wRnSM
	 O7t38GP4uacHVp5Kw3i1zFQb7czbvBXccN7rG0vm0xwcXxuZXDSmWeWdqrM/h+WfRoT/b
	 PgsNWQffgORUXoF//pUXng/wV1HiPUGJBcXXN4oQ4smhzbNg61gsOgzAn6NVoyayDxvRv
	 QjM8sES04jZtQEBl0t25HtKXEHun2aF/Q/QoYi+symzrVsWuPDlFh3XkNok6Vux1KwC/K
	 4Y8qB6KMtZE9eOiHIlly0xi0aH4ipXTPXsHvpHjNUv1sSuTyuFpEx/eB730IDOBiC9w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961531;
	bh=7GgnkQHdhOBX/hLYDks21c9wwu/oiX79r0ZuE1aSiFY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Xj+uXFhjcG5tx/2nYHZAmZVtEfKy3136rsZqeSLi1uCp1P3IPs3423OK8B35kai/w
	 NxlPWBKfRAmizf6ZkdKkNmtnG0CQ33jbzHhDVdczSkUso524z3HS7NyJPwJsFYgT+8
	 4PQIaAatzXcz4WBGySrk5eFaW4DEYFiJSALslocmwd3UOKaADmfa+iFhljerkjlIT2
	 jYDfGD4wohgVXQmMP7hJAD1zG3QPqLIAZQHVjlg+HellVNkWKCz/gBJ5JcqtDjqfBh
	 3Oo0Xn4hhn/9xWDn7tej8Ry9AdOhXXd+eIvlLMvmrJOQy2r0jCGR22PjvsyCwXfyAN
	 GoJJZj1gQVMjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB1EB608D2;
	Tue, 22 Dec 2026 17:45:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 53905105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 38A9880DEB
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1lVH4FwneKVy for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:45:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B49480C77
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=BmYTpiTv
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8B49480C77
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:27 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3vRxQIUAW4Wdg3vRxeFWs; Tue, 22 Dec 2026 18:45:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961525; bh=9SYnAWvr58z9NvOFAIDQx6Bmf3s0tPHwF3W7yF1RYp0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=BmYTpiTvFITINM2m3a4agzdWjF/H2SWVaIYPR1XLhtkE3SyzMLmxtEnLG3ci1UHtD
 1WaTPo3niNJXFfKud1C5//ybb90P8BR6TwdPMqTZoT9H9KXlId69IEqEzznIKeR2tf
 2lgvh371O6eNcfENviSSjcyRI4P+HXdCj6lSW4OsYCYIh9SuGRGzN2Yic0NWgRyjbj
 psuywpKQb/MzCNS7Nt3DWj9C1RiCiJbSoiW3/bATRMlmRyUnLkEhisDwimLnBEhMct
 N448lgvtwDWBRh7qrTEUJLEYAMaeSV05JfOsYDXQ/6jcxF6Lcz/JbAsG+mi2uDldE2
 vwqNWUaLPioKw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:45:25 +0100
Message-ID: <179796149618.934420.8708225685637416413@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261014211049.490297-3-yegorslists@gmail.com>
References: <20261014211049.490297-1-yegorslists@gmail.com>
 <20261014211049.490297-3-yegorslists@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE4FIxeU5CQZOb835s0mO+VfaEDW8lrJvdR9K9U1h83K0LdyfKMEcjnNnyBFiJkq2oov5UMz0Ojp+uwRs1ho9L4xO1xBtoeBBkv3uncKtSXkA4eWCHhJ
 geXFNAg3ES5XaQmn1atjZdDF50kjEMJL2t9li8rPLLCprmq5gpRJ2dHEyw7IieCragoduS2FnLzMdCaCGIwvOXV9Jf56HO7YaILTXkocUiBiLObaqJzjIL11
 35EOUHUS3YVYyWYJNDBL1kK0mQqWTj8vdVQKEO74Hw95yBKmomy6yRlT/MR7BcpdEGUmGIqSyDrcWOy3btPVeQ==
Subject: Re: [Buildroot] [PATCH v2 3/3] package/python-zlmdb: bump to
 version 26.7.1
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

Hi Yegor,

> +PYTHON_ZLMDB_VERSION = 26.7.1

I built the series with Bootlin x86-64 musl and Python 3.15. The target
contains the compiled _lmdb_cffi extension and a musl-linked flatc. The
flatbuffers directory is under zlmdb, with no top-level flatbuffers
directory.

> +PYTHON_ZLMDB_LICENSE_FILES = LICENSE deps/flatbuffers/LICENSE

Both license hashes match the files in the release tarball.

This was a build and installation test only.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
