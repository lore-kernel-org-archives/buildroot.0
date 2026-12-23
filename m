Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9689606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a12BK/8k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fqjCA8Zj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C4FF440B4A;
	Wed, 23 Dec 2026 11:10:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mDu6DMXKd4ik; Wed, 23 Dec 2026 11:10:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D7C1940B2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024206;
	b=g0lepPUXcpQEkQfgC2rF+9nALu/cMcDaAmRLoW58kt2n/4Udz3l2UsuCl1de++8103AE
	 KT0e+adU65mQ+/LexFW+pPAXMbPBtlvkLEGLyGL2UEBYz/IbO4OO+/xDZgcOiTGqLG5fo
	 HijrrZBd4WUQR1vnJpfeyu29kbVIkqwGQ6VSMYbOdrN2BVKxQCI5d1d88aB+H30xTw6k+
	 wL6OCr0znp4pAWVAXZKSK0zLpTGN9Kcqy0J9cIQEDYJV8f8w+jQntO5y+4K/ZfArtzzoC
	 W2Y6rZXNc6cMy/YcP+oWRSfw3NU/at9UpFBXgFsfPh5HSQJgfHDRLjNHkHTmhCIPWSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024206;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Mv96eay0QQA2+X30SDLBjrD6hk9q5n4styVNRprmlUg=;
	b=ZOvbgcV2fIIUgjjKM1lcrTqA/8irGKKDh1mTm03YuNKeFpJw2ap4orFnCmtK3tFG1DVG
	 x0CkGe6vJL3j7m7ujs6JyVTxyc1glXtPNXSgkyXecn9JYijQGe7VUYAGV8qYgUHCpzryP
	 hweF45OsIiBInFoPiekCCjdxHhdOn20mDx2eqmnvezdnVzLvsFD2PXmz7ZZ9ccqWNFOwp
	 18POdI4xnfWw0ExmutIVlEIWHFkGeE/Xtp9Cbx4WHnVzwxjr91hzm/A5tJXKaXTBkxZRT
	 Xt7bv6yT8laYZDkTKWQjWufcgVsjv7UaD/qwe0c9cQCCPHnstdO/srF1z+4phwdHtpw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024205;
	bh=Mv96eay0QQA2+X30SDLBjrD6hk9q5n4styVNRprmlUg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=a12BK/8k9QVx4xS22tVkeY4LFFEiFPPKO164qol1yuaRgxfRxySnKguehDVfMSf9E
	 xVQ7yrdjCNJmQ8opODEFjd2LtegAkTYTfcVLC117hqbgykJmjZMzerGCQk41LEZ8wt
	 YOkjIxHNUZhBZ9yPEFSYBaQV6NiUOZb+y+utUNXQIi7NI8VOzftTEYbPE51py+gbGi
	 c4TfgyPwILB1E0cLOawvwawmaMUOYG2KsWB1MLGwgzMIDWDn9ZRBbqGPs8EklNnF1J
	 S2vEP2H/NM6TVArhRIX22rgaCGAQZIUQ57UBBHSJ+u4T8j1RA2FPL5iwy8CpPQjNgA
	 L9vA3EvBI9zEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7C1940B2C;
	Wed, 23 Dec 2026 11:10:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BA9612A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AC4B460AFF
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KSqhu0hvikNi for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CC335605F7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fqjCA8Zj
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CC335605F7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:00 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKEKx6Fpi6VShgKEKxiM0l; Wed, 23 Dec 2026 12:10:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024200; bh=72yMPNqct5npC80MxipMWtabO3tCeLKHPDbDu15kc+c=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=fqjCA8ZjhM0N35owdocNEWiJrP+0qUy4kcYar7SKtAwaJ3Q4MCddv+oi02xrGaP7V
 ues2lEYe2MIr8sw16mpQUEXCfa1fZ546MONVmmzkHJ34S4GI6dM/Fp5GGNkW5WDVOe
 AC7Ga7h2P8jUwHxSmYHllbx++vwoL+bJFNxbsJU0T2qWuMnXr/y0MpiYX5dKzuNB2Q
 XQdDA/R0QtuGoqff6+k5Snd4cMl9MjSbnNjMKxjUOuCspPqnMZM4EPVmvAT/orpwFd
 U58RWvtp+Ir44pWcKHG2QzX0EukgbVs6N+fVBRCBZ8rq5ycMOQZo9ORaUPK+dtpaBd
 yZEotKMsk3tTA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>
Date: Wed, 23 Dec 2026 12:09:59 +0100
Message-ID: <20261223111000.1754329-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260624140645.185318-6-thomas.perale@mind.be>
References: <20260624140645.185318-1-thomas.perale@mind.be>
 <20260624140645.185318-6-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJltm4TlyBPAZs8OK4qZjVcnUA1mdqJfAdwogksND4RaQV1GRSs8Lvhe4ZaQczoMseijKqZAEogd7J+KwY+yZg/nwJRBeYG8yfDlfdnCiL5R9jDhsVoF
 fLAEOBcnrBDbz2bNhSU7lxDTKJcyE4OGX0fSNNWAH4mimtZCZDGf7NctzDz+gwrJ3mrA25X/WGKZio6LK946uRGt4Ec0UfNu35In9X/H4mJ4MS37tdkqxbIm
 3+yRRHc/5x0zX/7om1oJ1806k3etd0b8ax0HojNttPTKmOHTiQ9HPQsoS9Rg6gxC8hUHhTKEMbDTeAMB58QNRA==
Subject: Re: [Buildroot] [RFC PATCH 05/14] package/sox: add vulnerabilities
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +SOX_CVE-2017-11370_STATUS = fixed
> +SOX_CVE-2017-11370_DETAIL = sox-14.4.2-9-ge076a7ad

The corresponding SOX_IGNORE_CVES entry is CVE-2017-15370. The same typo
occurs for 15371 and 15372. Please change 11370/11371/11372 to
15370/15371/15372 in both the STATUS and DETAIL names.

With the show-info patch applied, sox-show-info only emits 11 of the 14
new status records. These three are missing.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
