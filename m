Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208CA606A334
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pi+wPGSK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=g+siZ1WV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1EEE60A9B;
	Wed, 23 Dec 2026 08:54:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 23ni1KRhJ2o1; Wed, 23 Dec 2026 08:54:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3E94A608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016067;
	b=NP3pYW+bJmEr2nKSxm/Z2FqXbZB4RWp4b7MBmz0s1sGWR1fH/FMO2mI/jLQDt3fJpcGD
	 9tUXLNEl7JsHXCUX/wFPbqnKY9OHiz4y63QoF+AZiMqEcefBm3zW7vR6KKIdLHEJ9KOZZ
	 4Fgwmu7MHdvUWGtFD6G6D1J2fZWpqV2+FH1tYclcqkfCbhuVbnp6yUmYusoBBbPqYJZx1
	 alticlTxnqTQzpVt0VImtnzQ1NmaCrv5wsZ26DOCfTM3rCJ27PeITBXos19WTb3P0Q2lQ
	 LswT14ORG2H+EIrkG5VGyo+qGqdHUFMnCC94MAiPjvibS4TtLBe9py6taWV/4fApc6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016067;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=daqwYdZzhCnk3SbOGonLqVSqC2MfisYwVNOYDzYtkwY=;
	b=FtUspddls2PubKC23cVYCGzvncVBLepWYEWRBCdSkBfnLCO/nosUu7Bn9EKQFMaGsZl8
	 AQgNaDVzLW+5twOAi7Oz3Sb2OIGRwy+iwLGs1yZ2L7RT9o+2GVXxnjRQLbVvd/3GYWC5N
	 Sz8907PrUcLJVMN1F3DeH7ajaMm2Yx/YRc1KQ2AlAegXa50JR6CGaYGCnQxXYcCyPOWkr
	 mWJbzB3wHp4QOCmSKAdPiY6nqIv5fTqrs/v22uAvqEwGg/rDsdW7C5Sjr0kBOFM6+Qtd1
	 DhD4D/lddDg6RxgYkcWHmke/ipyGYvnBDcrZL3GvYhZkBAoQWPm4igj0fqFyD06uMcg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016067;
	bh=daqwYdZzhCnk3SbOGonLqVSqC2MfisYwVNOYDzYtkwY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pi+wPGSKmfbZTOAk3VEfKSVmhaAPa564OnERxRC/tImh6A/qTQXCNoznwHB4srl37
	 C04Aqmhu5KUfDhZmbhoo84VANoumiUL8d0/MLsKIdubJFsrubqzAD5b7tOY8L9z1OI
	 IeTvPrtH1OwOzSUOyM6QU46IQwUM2UgicVvL3gxUMaUcKq31OoIPfnLRqhIojeu9Rt
	 lEWZcPfi5krlK3GZ7AnS2e4UFOQEvtxOj7+lOxEx0ebKuF9iI1eaCWTKhnnU/Bbbzw
	 PHbnufINmxpQimE93MMDryt+EbEeSpyZXi+NIFmHOtjapxq2WmE9wYhx94mnyQLNvE
	 NAu+RIQQUwMEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E94A608D2;
	Wed, 23 Dec 2026 08:54:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D977C2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BE86C402E0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EL2zFVP7OiCj for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 33C50402BE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=g+siZ1WV
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 33C50402BE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:20 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI70xQw3UV5J9gI70xChnu; Wed, 23 Dec 2026 09:54:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016058; bh=vHUjul1DAO+Zkgv4VmnSaRtgsqhyOtTsvxYDGAJaQ48=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=g+siZ1WVhhlHmtgNeWhhrrYZjfRrh4HvciX1ieMTnEimT273YxdAqOLWjh1UnF2RI
 FH5fMzLfP3nXlElx/WN/8jrudxrwwh2inEQTna9bbKU9y+E76yQvXQXqkpjiIfARDZ
 aDW9LjuR+DWzRHLiDqoEIOC9JUm1aZe3ed6v0e6CJ/JDe0nUDwPc2nFARXku6w/4Jo
 K4rPpi+iGHP//JPOzBoJof8IaaJ05VOl7OUfl5ofySDdnW8v7Go/UQa6UFSqkXIkRs
 PgPzQEgwTx80Qv1oWLYiVQbynLKeWwEYlU44QQxlj0u6e2H8zGYymcLDGoAyClXzMD
 uCmqKeRxCWH1g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: frcomdev@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:54:18 +0100
Message-ID: <179801602128.3730859.13870706842342613363@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260428172119.2746-1-frcomdev@gmail.com>
References: <20260428172119.2746-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD0hZXUUIpJNbwpQjLA2z4fxPEK1rSFHYjaZTpJhsGfb5iL5rGkbkedcIThXRxG7iNxIqwz5USUCZ4livDxwUghNdoV9EATT6/DrLJs1g80P28BrsA1g
 SAK3LL0LdkvYwD0JJB2lkeMZz86bZFH3tJdwzc+LLEtl5YW5RcfaDCqTQqaX2jdvleP2kkQ/d+uw4KcKamm3HOB7pg8Sx1bxpc5VsHhQXpR4hhQPJz+kQ3p4
 XjiTzEbqu2Fhi1ljd3Pb2g==
Subject: Re: [Buildroot] [PATCH 09/13] package/python-pypdf2: new package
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexandre,

> +PYTHON_PYPDF2_SETUP_TYPE = setuptools

The PyPDF2 3.0.1 sdist specifies flit_core.buildapi in pyproject.toml.
Could you switch to flit so pkg-python supplies host-python-flit-core
and test in a clean output directory?

> +PYTHON_PYPDF2_LICENSE = BSD-3-Clause
> +PYTHON_PYPDF2_LICENSE_FILES = LICENSE

I verified both hashes and the three-clause license. Please also wrap
the help text and fix the missing final newlines reported by
check-package.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
