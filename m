Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0EA606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MkbxBfBa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=O6SSCsBj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A857F60B29;
	Wed, 23 Dec 2026 11:10:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4W3Kr56FhnVW; Wed, 23 Dec 2026 11:10:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C22ED60B19
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024209;
	b=dLVLr0sX0V8UtqUxBt4soXZlYRpOhXA7/eI/fB8jtD6h8WCbD1c1oPPbbssvXLMKRzcb
	 s3Hc0zPQtiF9C/WiTT7pYZ4HVt2RLwWVQdVA5RVMU9rkFcmJh1rvVgP3Jicp5ZscJ3RWP
	 QL6yQeWzxGfMkP38mPS7pL0FJxNlbdjN8cbLGv0zMJKv6vTO1z6kz1j8MSRRfjmu5DGMn
	 KxjvNLTAGx/9dELkx4/LKzb0A0tP9H/jNSI2R/u4EE2uHo2UkbaUWwMLjey+wbiN/JVsd
	 PmmKAzCG3i8jiJHGB9G3we6yoM6QcKOzn5Bb3H/wVB37LtS0UYS/oZrm9vGCRG1DgJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024209;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=aDQvjjRWjkGDHGOLgvxtmutY1mLTPpR/9X+z3J/fq0w=;
	b=OwzChx1joj75r8/XTB7D0LRNHlMRAbJU6Akzq6f9YjwQzRz1RO9tLtwQRxKnvoKRh+Y8
	 yxH2qeoBgKPfjaNrXjAicg+t8rCqRpaNhdmC/xFz1LOLMg+ldPfbqiFuwL+/Nhj1mcfBl
	 7NZFPJgL5f9+nfStvLK46LT2vIN8gcRzRHEvDx2vcYQtrAEOf2HPPWvKHQMKUvsVc2+uH
	 ow67O60c/IUMaCh6VeKrYSFpKYCrij+veswI2hKdTtUaT1ahGKfdi+3nhMKj77oT04YAZ
	 CjqBPtxPakVclLy8f/x2YcCw6Ztf2jG2sryUQR5ev96dl7eV3wPVGpq6eOQh5nBJVnQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024209;
	bh=aDQvjjRWjkGDHGOLgvxtmutY1mLTPpR/9X+z3J/fq0w=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MkbxBfBa2TsqzpWLUWraNoQQBw6pjxModWQJ+ofatDSfOn2E0hUHncdStkCew+waV
	 VB+UHwBzxyFLu7/E1GAtDP9Fai2O/POwSRi3an6dgdT6W+s0V715SdViPLEB5ia/cH
	 03W0ORw4vD3+vluSeef+tJMtXy0HBXXxoA5VNWvpT7smFEu+OVNsMgVz/wgeX1v8DU
	 xeRIaX/sSltGR/tBKFE4Nku1aCZwkZa5bbxoPCooi7lL4YQYYy99+clTum4bpobUUg
	 4oSw7MxmtEpv+IqjbZvKar+7zNUmIwhI+XA3KlPBFwMA0aVAfPLnTYso1o+xjv14En
	 4/U8FlTvuJ/4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C22ED60B19;
	Wed, 23 Dec 2026 11:10:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B1D9775
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A30F6401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9gUGsDv0kq-z for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9F63040120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=O6SSCsBj
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9F63040120
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:02 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKEKx6Fqe6VShgKELxiM1C; Wed, 23 Dec 2026 12:10:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024201; bh=KUXf/Bac8YixnwOM/DVKPtfdjoNHMQsAegRUVZHtXro=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=O6SSCsBj7fVZ8ot3VC3YMNR3tlJVMPiDq9NaPnUOEZNUCx0ugY+N5Bilfoct6V8ud
 DbsfZKivuH7NMElBCXvVLGA1Ir5gw5HjNrjwttBRB6bpp5Uy+YfbEEcRUDy3t1t5ch
 mmXj71BfszmIv/aXVIs518zN/jDoAYhG+JKWlNxeXVxkXn58c+QNdsdQCtA38fT/Jb
 GlRL7vRBjDubIuhzcutox43Fv1hnwfEhI0vXmIXo7j5gsSiDLsjd2r2jG0bXb3T+J9
 jZiNXGiqVZ6O8Zi/ee5uKaZnYYdQHGKhjlEtNAGknIMrRikbvNbvjofUH9eI/VS/ou
 A+SeiR3uiOgHA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>
Date: Wed, 23 Dec 2026 12:10:00 +0100
Message-ID: <20261223111000.1754822-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260624140645.185318-7-thomas.perale@mind.be>
References: <20260624140645.185318-1-thomas.perale@mind.be>
 <20260624140645.185318-7-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCL0vCl0wAH3bgWBIK5xxhFGQbLpFUEwFqvnYJMlr0KyZb9/SN7V+RK5jH3mtNtdJHvK8ypEbVNT/bd35NUCFjzdtCXpN5pE5SES3kZNT6xexjOhhbc2
 INgdubE7jjzgLi15oU1cKtzUDAxBLZ9/m5fXyGGgB7EKx1r/Ev+MX4IqqdJnFN9do3eNXWOQjuK33cdX/2+OpfosNhJtDyuIjtyFxmgmX5Rc965SNTubeItP
 J2Z05qOemBce18YZj3Trd22pd6ydYuSvEqibLh/eMiysla4Ui1kxsk+hHU0Xt0sxf8ppXfskWdaVJtu2nZNU0A==
Subject: Re: [Buildroot] [RFC PATCH 06/14] package/php: add vulnerability
 details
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

Hi Thomas,

> +PHP_CVE-2024-3566_DETAIL = Only affects the Windows operating system but cve.py doesn't support environment check

Could you keep just "Only affects the Windows operating system" in
DETAIL? php-show-info exports the whole string. The limitation of cve.py
belongs in a makefile comment if you want to retain it.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
