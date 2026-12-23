Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865F9606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=al1YnCMt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jIu0WRL9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E60940B2D;
	Wed, 23 Dec 2026 08:54:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Jc7HjOL_gmS; Wed, 23 Dec 2026 08:54:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E0D4C40AFE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016065;
	b=MsRU9AUmzsLZtgWwFDu0r8dvXXouhemuACIM7II97Ty4UkUmGlZs+2jyxxrO1GUYcooU
	 dkXQFiwK9KaLtZsu4+qt2JkT5uboKY2CDkQGSctoyGk/TggWT6/Q2Tz6LRPj5LlfHX05R
	 u7oM+gsYVn0u+w22mum8IBjF+M4loPuTbBBQHU54S3zEakb8+bAXFADmGnhmgAFpL9UH8
	 Nva6tiwqKbiUaqYPaoheLMDaHK7PO0aapsUfjKooKX8bKEBYgsFB1zthvwESqDpJs3SJY
	 KNXUPWZ7wIBAJTg19ZIN//dgINazrgYixQuwj1Z11dHgiwk3pL6RAE+GwMtl4whEkLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016065;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=smj97Ni/npWQWL4JIujtP7VZpmMZHjkmV0zlx2Gs1xo=;
	b=fXplKYOnfD634HbJ6O84nOpoV3f+xLppwAvtw+I55enZsKNKhxpgrCJclC2c2p0kQKZQ
	 PWTDKckRnloDd70OwervNHnaNC11wJfKnnp9V6vB/xmavaeAjXUeXeIlELiJyZaEhTrDT
	 H4JpwHb4Zazn0SH80skIEcrhhztWfrKdNOwCy5YcZkpsIS9U4S02ewy8CjUd/01tQe66t
	 ireDdamlzFPoO/ErorJoj9+sPVu222j9USSd43vo4go5r+AS4F1oDgTCIIGm8irZq56d6
	 OzV9PZ8E2zDAxP0BPWwClXyt6WhCsIHKE6CIMUfha/X4ACXIvgGAF6w+TqQt4PPp9DQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016065;
	bh=smj97Ni/npWQWL4JIujtP7VZpmMZHjkmV0zlx2Gs1xo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=al1YnCMtNn3c6j1ZclRbUCF9x40H77yzByYzxr9MIqP6taezW0GFWTix6gid3WyOm
	 4MIahnKlkStievmCN0UfKvsZxRUJsgPR2MTBw5/eHDsPEnhsblDyLQoF6qYeGY+JT1
	 pCKyTiwVnWfsMXR8eQNdEVIXtppv3RXWvSmumoA08O62smkFpP5JUs6lAlPYw/811Q
	 N5YqKsgRb4Zc/vovmm7XB/8ukh12lIcNVl40OeRH22meAc3V8g9cWt1PSqN2GK9g0d
	 v18zIo3ISgcxnm67ASq0kXEuhup6PeeR5sudcPgxZ3Tj6ipIRkYROizZN+H4qYZ+fl
	 DLTeiTzgROuVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E0D4C40AFE;
	Wed, 23 Dec 2026 08:54:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6021222B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 51EE2608D2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CMGbQmCzngYd for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 62C3560A99
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jIu0WRL9
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 62C3560A99
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:21 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI72x4W276VShgI72xh7js; Wed, 23 Dec 2026 09:54:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016061; bh=wnnDs+7KlKXjY5qmMeQmkfCPESBzboZkrQSQqR0nj9I=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jIu0WRL97zFQihQdX/SE5CYKC666jsmGKhYLM2No5FFxX6Gq+/1mHkNYl+PMbMwTR
 3oGEw4H43eehBvLi/iNYHeOo/WZqvBolwQUnN1TY6nN+/w/VVWbG8NcF3QpsP7RIpW
 79sXlLpWpHhTSjdQNlUdXCPMQDx+SYup4b3DokLKHylszLdQBG8A871ysXcMZYrX/w
 D1dWq/hHdh5vm+SZEJeP/Rtr/nfzfPvXZVMMup2gDNwxAOeeWdlnwpgqVC9zwvCsE2
 eMd10qzbdqNnNZpjVecpqVHVyBaTmlYiOqSCLETLZplA+r1xl4c+q+xMbp8kO73iXh
 Jfv1XB6N8mO+Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: frcomdev@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:54:20 +0100
Message-ID: <179801602153.3730859.8868882309506545099@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260428172755.2865-1-frcomdev@gmail.com>
References: <20260428172755.2865-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDgTP3ktjotdCZW00KbXabeebP6Vgp16ZiF2QTOdfPdI6zAXJY3vGts/6Ji9PVMQ2p9VW9Kc9pMJffX8Y61RoHTQ8bDLRcR9CMych/VjRnK/twaiC+7q
 ihR6icPo42W85CPA2Hnk98Yi28Bt98/pZ4AtTzL6hRcDfUbuD/lPoFo1ZTt5FtIeYrHWOjbBoenQPy7VYb/ep4y2iTUeLTYqjDHd1aQkaQJtWCcFmSklMhsM
 Jx6bclIp8ZQqGpXlFdBSTw==
Subject: Re: [Buildroot] [PATCH 13/13] package/python-azure-storage-blob:
 new package (12.28.0)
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

> +    select BR2_PACKAGE_PYTHON_CRYPTOGRAPHY

On SPARC, olddefconfig reported an unmet dependency on
BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS and listed
python-azure-storage-blob as a selector. Please add depends on
BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS here and move the
package/Config.in entry from 12/13 into this patch.

> +PYTHON_AZURE_STORAGE_BLOB_DEPENDENCIES = \
> +    python-azure-core \

The four packages listed in the 12.28.0 metadata are runtime
requirements. Could you drop this make dependency list if they are only
used at runtime? Please also fix the space indentation flagged by
check-package.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
