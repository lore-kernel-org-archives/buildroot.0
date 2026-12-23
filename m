Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94837606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e3nC1Q/7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fvqUXQNJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6BD2440B05;
	Wed, 23 Dec 2026 08:55:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6EW7lWDjidkH; Wed, 23 Dec 2026 08:55:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A3B7340AEB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016107;
	b=Y74jLhomsnVLgnz/MPDI5+uq9eUXxkALKB3otPtNqR3qAXDMnNLSWoo7tGnY2jkEHcra
	 bzpy/mzewJp9+2bTU8qLCN4NJCnEse9HHUSGM16SVu+kdzVVEgoxKsqYB9pvnYr2RIglo
	 p/Ni2IKl8ErM29IoNYyyXtKub4UAegsdsEMVPxeLpFG4qy3NbjqOBT+Wwf31+vYSJBx4K
	 bjo0uPVEL1yknXuc52HMLOk4mFKvl7WZRR+xN+vptslBHuJ4t1QHES38pfGWdQ0hhMC5J
	 secyMegNqidSgam0HCaCoFM9ETh5VaGlgO13+zjlu+cuec61ImfEA3o5dDC0jFj6o5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016107;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=N1rZipuIANc1UPR+dLby+n1PQP8UaBVt2+KbhgaoiRs=;
	b=nyUyATmBkJiODRjSN8pozykt+4wtf0hLGvpLsHLiPszJ61GAGIXp17jvLntrNcaBh2Mr
	 faGq6uRh3KZAarhMCw521lY/hrXCGdNzd6iprkLVHkfGKxHwhnR2zTPw0bKTKlyhCobIZ
	 +/safwM0FSejnzQpPU3lEpn/FPX2BbzhrxrWQ6mpc8oVD8ZGF+tmDYHGmwZdg02JG280L
	 ji1QJAB3z68qy2npvWPhtXn4N850q3VIrW9IEGj2pjX3CqQLZwcT+XyG6pBPSCtlf/F/h
	 UqKDxGlSgSQSH0bnDZHXEQN9FYyCwBP04HK7testvwXm1RAi1+tpzYVmQB0PmJy9RBA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fvqUXQNJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016107;
	bh=N1rZipuIANc1UPR+dLby+n1PQP8UaBVt2+KbhgaoiRs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e3nC1Q/7c27zJvYWRxh0P3/9OB4P1bOVvWb5r266Musz8BhEVWHdevOV5FvruU6F1
	 d6/MXZIyu8hoTeo8ZrFefQ9MCxz4astrDSaQu/0nFtBJY4yL4ETe6rEBvm6KthqQa9
	 KEuKs9vgoMN3w6PNZSVf/N2pEZr1rMviqqA9rko+ex6QRNz2yl2cYc6Zo/Y8XrkAUY
	 VJjR8fBw4aV33tKq9tlqAuWufkfpxp1QGW4fWqPI/Hi09/X9PnKCX5E2FIoOdr4WxN
	 QdsVVpX+ii36oh/a1NitaVjbpC58fIZ6Je8S6vzw26PYMc7wskJ6JA5JzVlvwsvIqX
	 JoJvAwC6hXeSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A3B7340AEB;
	Wed, 23 Dec 2026 08:55:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A971E345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9BA5B40AD3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qP2k8rd1RLZk for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C104E40AEB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fvqUXQNJ
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C104E40AEB
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:05 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI7lx4WWF6VShgI7lxh83X; Wed, 23 Dec 2026 09:55:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016105; bh=fAKl9Z28PmCtNzTLCfdkeCX7piqwvUAb2RvrZKu1kxk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=fvqUXQNJ+lMPoN3TDer3M+TEiPd1A73MHGaqEH9VgUWZTKp2LQkwBfLwuN2NO2WGv
 ULGmtI2h9GdaQOYlg2WojZyAXd/dyNqD1YQJissYGgzhIUT6mDB3F2V8DGZrlJoABl
 0zMObzKL4Dz7YRnrRk5LHb7GEeuwp/MPmNcEBjgWJo7zdVENWclbhCU5HIebKe2AJo
 jHva5ycdvlCIsHE7eYKYXPNnl91lj4eIL4BT0TGpWyTnCfaTXyU3I19W4yKQit/wYF
 dqbJyXJiWF1gr6uodScwFebj/mCdu9QcnJ3tOfdRNksYBevmzkGEvdmYInDsufEHeV
 NjNfyN2XlQ9lQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: james.hilliard1@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:04 +0100
Message-ID: <179801602177.3730859.9712648089420673231@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260526211035.502534-1-james.hilliard1@gmail.com>
References: <20260526211035.502534-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIcMkdBTgtZYAK5sGkfNSc/P96su3ExavZ3l3W8iI9Znesq2xZHiph/gA23/c79LO8fBKEMaOcMNqWqePNcN+Wjdy8FmYQfZbKSWRf3HMD6rGyjwjM+q
 3CboxL5Xypu1dga+J/uAF9ve8q4HmD6obTTxI/AAlkMM9K5pSn+LZ6J+JA7PTedAS0GUlitxiVVaDjB//JVN3iSJn1y3s7xjgG7PlYB9sZsLJDlZKU/Ofvcu
 ZSwbYUxyGz2sRijmVBkJ3AGAY9jJHCNuAplfj40WJww=
Subject: Re: [Buildroot] [PATCH 1/1] package/dbus-python: bump to version
 1.4.0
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

Hi James,

> +DBUS_PYTHON_VERSION = 1.4.0

Commit 77e4be3ed6 has since bumped dbus-python to 1.5.0. I checked
master and both host and target now use Meson, including the target
Python sysconfig environment proposed here. Can we mark this superseded?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
