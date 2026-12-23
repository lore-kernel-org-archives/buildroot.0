Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E35606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 04:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pBBiuSwk;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+gYnqW1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 437C2606A8;
	Wed, 23 Dec 2026 04:32:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tnlOEC5w3jyn; Wed, 23 Dec 2026 04:32:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7CDDB605E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798000368;
	b=RPSWI9kgp1iE1w+Wd4pIkjm6fNDNK2osD1qTerSZC/fkZeGStfeqcapLJ1lO/9WpmVoK
	 VlTb0db2pqbPFtPqT2nUoASKrbfwuhxaLMYtQapgYs3veibm6bLQCNuTkoac1PyefBIqi
	 z9UIEVGtRLI5PXfNiXAgCfEBQU9xE6r49N3sTdbgotcKBk1b9bR3ggDR7nR/O6mWgI4Wg
	 9YrcQjypaBqU7AWP4OrVLhSn0JG1uUcVO+SUjp+sjM5R9SyPQV4Z+JWMbvJHPo/tOVVnG
	 Rz7YSNW0kaZh4viUpDlDfnsYQt5u7/pLeMA0v6Nc7LhH62uoAYmyRPfUWQU6D80AIFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798000368;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pa952BRGpT3TxcoziIUyD77+qQs3eHvdqkb9EqxdBkQ=;
	b=apV8qbVsdiwHGpDussHFjm6VCPOLEgQhjiuIjpog0zCLaIF30eNyc+FhNXlykxeQEZUC
	 fn08mdlJJpjsku4w7ukNyAIEKT7t8z3yBpg0TBQCWZmLMuY/KTaGfndkA8SNn8ISeaikS
	 y2mgSPpfoYf29HHtN3ssiuSyFnxuoAPfMAOnZ7JDuFQiLp1VVbtSQO6Ur6Zxhp9osiH7A
	 c2ewwHuUmjl7ylXpzOBfCLPBDl9/nTkmjlTjgIg8zLtVaTXRoleGR/rUoPDOFFbI/eJIP
	 ycuTMUIc/U6vYiCmJPzhkzd0Gxqk63NrO8peXqJX27DbkzUK5+j3UcnXteN1vjZzwCw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+gYnqW1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798000368;
	bh=pa952BRGpT3TxcoziIUyD77+qQs3eHvdqkb9EqxdBkQ=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pBBiuSwkWMFZaCqCpGn4zh2ERBDiVxr2v7xL4pOuuFag20nkxjFse33wwNcGV45a7
	 xJgLbzYYT9BbmV0mafw2n5TfnNpAI5hXVrPQKtwVAvmnFIu/GRIWUKrd23h18F6/1e
	 I6vzZ2PqSxl934cS9RpdRjJfeXoJYyF5IUuux/FyD6Xh5iJNzqHeahRh5KpyNDBiqY
	 Co4wsadZ80HvL9pTSUP6heZsRlFGVid5oXcicaFMzTCEIWgcSbqONsbB6NggpcaXxR
	 TlJNHI8zx/4kB8XdoSg4bZwHFYCm9ZxSn2XXCjRQG8dv7SCrisqmV/TfedHqnb5jSz
	 Grvlk1C+pa6Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7CDDB605E5;
	Wed, 23 Dec 2026 04:32:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B370345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 04:32:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5934E605E0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 04:32:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X4PYnYkfkelr for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 04:32:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 32937605E5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=q+gYnqW1
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 32937605E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 04:32:43 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so9900835e9.3
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 20:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798000362; x=1798605162; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VJ6MBGWenPScOb15GcGQAyBCrTTvJb3Tmqxq5dZb+aI=;
 b=q+gYnqW17mEVlKljzALCO+QHUxsMWvVZSLc09TTQilsvnpdvyXgDtHmYQ8ekHc26jA
 CCEEOsDeDqctOK2sQqM372OsMnIIhDo65f7NrFFtmIfDHWTPoCB6LVBqSk6KIHQMhUpg
 G7zEvHLkrGaYBnt/7YK8tzpxuvDP7MOGVimhT/5ET6UkYsVAAVc9P8ZEJlXK10/Kljxf
 9kNACu3pWCKYrmA6aOmTUW3wM0g0ww1abqnUkqGA22i+Kodo1GGLwnzSKGYElOGyf8wL
 26P0ZMIe4TOwf7tuGLA2MKPobKkq4psjHohDrxX7E372qCCy51zSAFI88MbMpz9zQD0c
 5WzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798000362; x=1798605162;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VJ6MBGWenPScOb15GcGQAyBCrTTvJb3Tmqxq5dZb+aI=;
 b=E9Apz/X0f7WqpKJIlQ0qBoUVGiCoIBQsJ4kzN//LQbrGeniztLL277pjNeRAU5O7xh
 NyX+Ebg5FCUSisATPl6+9MAaXIYI8jet03689Mf0ZBbu/euy9yFPDLvFCjL//zlVk3bE
 FARMZjcz17yoNw37gBj0fgkTFlTUDYtylfdyOyUcsI7HDy/Aq/hXYuOCTr2jRmbR7wtF
 BmLgNhwqL9JpvrC+WCpD90CQjLwUNGk8haiN7h8DMZle0HfOAjbFeEOPDfRN23haSckR
 jjZ7sWWlaVsY8F2xhySe11p+dPlX633LmFP5RttECjS3YWlydfgtHLEBbbDXi6NJWS+K
 WxFQ==
X-Gm-Message-State: AB4q+uHAdak29+vr1MBut2ckT0nS/CWQ2gYxxxACduEKIopvQZSKVed4
 EwbVAiWFnE62KrVr41EEwd6uvPpF/T+tWLULyo0c1PQN/0/1KOLXw/LASShmJ0Xa
X-Gm-Gg: AZFdTZfeYtMbv5cBayPbdVlgk2GPJNZYBvlGAk+mO5ZKk6mInOaFkqq7ZbliteEumSn
 xu0imtsxzTdZzQEp/6kS90sdxRxn2PmKO6dWZeC5z8pEvRfhp4H5tmGvRCPg4ekCNdV79wmUn/L
 i/IUyWT17vqn36lQdH8tMrR+5AApPDaoTfNRSdbPg5zwc5SgwjOpTF3fMwfGNUWHAhA2DMWaL68
 5tZM6KqBNzZqXqtAyrTn180PCgBvHP1tOCHFK5m2FjFjF9PkIKiT73viOf8LliDwNc2HDyJ9igK
 hjMexjeI3hVIiR+/DL4xTqqvV3Hf7hnKx7DlIT/nXPtuMp+fIa5lQQIgL+ZO7St81Si9BolJDW6
 5hmmmaoLBZp1xwLw23oCBkg2dB5C3XHkeGbIWN4Je7QaNeh7O8pPHqOKeSVuY5wRQE/XpdObyn5
 pK54XDAIiG/zWKgl7IqXSkxiE7BEurtIiIJlRJB9J16qbP0fITGsiFyzwyfc94q9RZW4T1maYz0
 lQlYhwBaILT5Rp39MJ+9FzZCn47u2Fp2CWEagAemCt6uPVWVAWlvtYt2BqK2JDJn43b3Ba5DHJ9
 ZVxuznFUjNFBay1NYWuEM8PIN4hsTLR+401vw+Ma8TsS6kb3tSP8hg==
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id
 5b1f17b1804b1-4bdcf8b0938mr77358175e9.22.1798000361841; 
 Tue, 22 Dec 2026 20:32:41 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1cceeb6sm26809347f8f.49.2026.12.22.20.32.41
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 20:32:41 -0800 (PST)
Message-ID: <6b2b4ee9.8eba79b6.7a891.a176@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Wed, 23 Dec 2026 04:32:41 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-22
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-22
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  5  | 16  |  0  | 21  |
  2026.08.x  |  9  |  4  |  0  | 13  |
  2026.11.x  |  2  |  5  |  1  |  8  |
    master   | 33  | 81  |  1  | 115 |

Classification of failures by reason for master
-----------------------------------------------

            host-crudini-0.9.6 | 5 
raw2rgbpnm-f28b903ca63b4c22... | 5 
                       unknown | 5 
                 crudini-0.9.6 | 4 
      host-python-xmodem-0.5.0 | 4 
 ibm-sw-tpm2-rev183-2026-08-26 | 3 
                     acl-2.4.0 | 2 
            gdk-pixbuf-2.42.12 | 2 
          host-xfsprogs-6.19.0 | 2 
                   iotools-1.8 | 2 
               libglib2-2.90.2 | 2 
                   perl-5.44.0 | 2 
         s6-networking-2.7.0.4 | 2 
             util-linux-2.41.6 | 2 
                  boost-1.83.0 | 1 
                  botan-3.11.1 | 1 
                bpftool-v7.5.0 | 1 
                  chawan-0.5.2 | 1 
                    dpdk-26.11 | 1 
              fftw-quad-3.3.10 | 1 
                   gvfs-1.57.2 | 1 
             host-libbpf-1.6.2 | 1 
            host-mfgtools-0.02 | 1 
                  hwloc-2.12.2 | 1 
imx-lib-3f777974c0c146817e2... | 1 
libdill-32d0e8b733416208e04... | 1 
libftdi1-v1.6rc1-2-g92d657b... | 1 
                libglvnd-1.7.0 | 1 
                   linux-tools | 1 
                  linuxptp-4.4 | 1 
                    lua-ev-1.5 | 1 
                          musl | 1 
                    musl-1.2.6 | 1 
            nodejs-src-22.23.5 | 1 
  nxp-mwifiex-lf-6.18.20-2.0.0 | 1 
                   oatpp-1.3.1 | 1 
             open62541-v1.5.10 | 1 
               openblas-0.3.34 | 1 
                 openmpi-4.1.8 | 1 
   openvmtools-13.1.0-25218885 | 1 
               procps-ng-4.0.6 | 1 
        python-asttokens-3.0.2 | 1 
        python-automat-25.4.16 | 1 
python-remi-2022.7.27-37-g1... | 1 
 qcom-db410c-firmware-1034.2.1 | 1 
rtmpdump-6f6bb1353fc84f4cc3... | 1 
         s6-linux-init-1.1.2.1 | 1 
     s6-portable-utils-2.3.0.4 | 1 
              skalibs-2.14.3.0 | 1 
               trousers-0.3.15 | 1 
            vorbis-tools-1.4.3 | 1 
                 xenomai-3.2.5 | 1 
                  xvisor-0.3.2 | 1 
                  xxhash-0.8.4 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    arm      |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/26b1dfa72f7485aff37792609d4bdaf7c0819255 |     
powerpc64le  |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/8d4a5da29f2af302220180d184e59ec0114a1d33 |     
   x86_64    |          boost-1.83.0          | NOK | https://autobuild.buildroot.org/results/d399341f824cf75c5c69d90be10316359300ec00 |     
   armeb     |          botan-3.11.1          | NOK | https://autobuild.buildroot.org/results/b262d547fa1bf40912d470e8d3d3be9e3e2b7516 | ORPH
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/1e431f9497b384fb5131a094a283afe06c19cf74 |     
    i686     |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/6950793aa051f0e2b4a34f4f0bfe8f61549b32f2 |     
   x86_64    |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/fb70679d879c7ca4867b3ffdeeaf4e9df4a5d19c |     
   x86_64    |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/54ee17d366de1405f11771ce9c8019573045fd25 |     
  riscv64    |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/d3637090ee9e262997b338e63ead650486782f3a |     
   x86_64    |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/ff8c00d94193d997b24b1962411d0e12cd9dc59f |     
  aarch64    |           dpdk-26.11           | NOK | https://autobuild.buildroot.org/results/a21887e373af72047dd2323e13a2ca5e7cba3f7d |     
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/791a29c24f615be5f045b6b0cf0c39df79856099 | ORPH
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/98135a4ec69440ad0691dac3f32ba66e101e6fef | ORPH
    i686     |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/d82b563876478b811937b05408b5c83de648ee8d | ORPH
    arm      |          gvfs-1.57.2           | NOK | https://autobuild.buildroot.org/results/cd3c81959d69d598bbcab95ff9d0b2726b62b6b4 | ORPH
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/c7bafe4b12bef814af4245d82831f27299c19732 |     
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/1269b0d671f909b3a5f76b404819c574986ae33f |     
  aarch64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/b2e7a6aff2fe593cde2e4d18603dfb31c64aadde |     
   x86_64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/f5bfee6fd85ca6692590167efad301123a966fa2 |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/8f0bf0ecc874c2cd7bb9e0fc7f13bc10c37b94b6 |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/148381b74c9ec810a2979e827ecbbd1cdac94913 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/d352bd8bb3ea3f03aa551a71b2f5b90c83a921a1 |     
  aarch64    |    host-python-xmodem-0.5.0    | NOK | https://autobuild.buildroot.org/results/b2628f11623f54f878250ed6d411bde96fc48071 |     
    i686     |    host-python-xmodem-0.5.0    | NOK | https://autobuild.buildroot.org/results/9a136504922d78ac110d5670a2099f02f8321cd5 |     
    arm      |    host-python-xmodem-0.5.0    | NOK | https://autobuild.buildroot.org/results/86c1fc8fc840aa327044c2b6be1aa48d0557350b |     
  mips64el   |    host-python-xmodem-0.5.0    | NOK | https://autobuild.buildroot.org/results/96304c6507002b190c2e51ce3ec8bab93e44c109 |     
    i686     |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/81d367a4cf41824ef3fe5e18a392442653799c5e | ORPH
    or1k     |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/d296246b3622239c4b71fd999c57160fe98e6580 | ORPH
   x86_64    |          hwloc-2.12.2          | NOK | https://autobuild.buildroot.org/results/8c3095d433ba04bb74315c296e0463d6f2fb3097 |     
  mips64el   | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/e6462ec2a2e0d74f3abbd61f30e865e7d86c81a8 |     
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/ad5bf7f4b5d540f3b24fe43276cf6a08d85c193f |     
  aarch64    | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/2b8cd31b89839fe94442ea1cdb1cd18c2353b85c |     
    arm      | imx-lib-3f777974c0c146817e2... | NOK | https://autobuild.buildroot.org/results/50f8780b6b2a9fc4b00951e8466a80532f947cec |     
powerpc64le  |          iotools-1.8           | NOK | https://autobuild.buildroot.org/results/ba976e4f3fa35b293a1a278e5ce141f869796616 |     
powerpc64le  |          iotools-1.8           | NOK | https://autobuild.buildroot.org/results/e4905f1f5dd9bca6f9c9613396f058ceffb7fce2 |     
    i686     | libdill-32d0e8b733416208e04... | NOK | https://autobuild.buildroot.org/results/059367ae60bc502e49ffa82176a4e1b9e0930b07 |     
    i686     | libftdi1-v1.6rc1-2-g92d657b... | NOK | https://autobuild.buildroot.org/results/0c8e0ff477f034d90dbcf8c2a8f0d5622a4d618b |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/438ee3899784bf3a799e33c0e3079d26d7d92fea |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/50c169bd3a52d2339f9cb720f049c7067d3c1b7a |     
    i686     |         libglvnd-1.7.0         | NOK | https://autobuild.buildroot.org/results/1f529512443dd6406108b9103a2b2315daefa114 | ORPH
powerpc64le  |          linux-tools           | NOK | https://autobuild.buildroot.org/results/e300e7fa6edbf3af6fc03ae93084d8f79c50976b | ORPH
    i686     |          linuxptp-4.4          | NOK | https://autobuild.buildroot.org/results/606bc9b719f9b2d1d5658c7481464067529312a7 |     
   x86_64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/cda1cb6765b30f677aa11e92557534c438310a12 |     
  mips64el   |              musl              | TIM | https://autobuild.buildroot.org/results/be44d96257df9d11d560e18f384f3e239eb4074d |     
    or1k     |           musl-1.2.6           | NOK | https://autobuild.buildroot.org/results/0793127dfc17b995f3bda70bde8cb74e731b81fe |     
  aarch64    |       nodejs-src-22.23.5       | NOK | https://autobuild.buildroot.org/results/b250328739f2bea08c9f5ef4504a7e4880000bc1 |     
  mips64el   |  nxp-mwifiex-lf-6.18.20-2.0.0  | NOK | https://autobuild.buildroot.org/results/bfdcfcde9f8087272821b7feaa53ac715b505fd2 |     
  mips64el   |          oatpp-1.3.1           | NOK | https://autobuild.buildroot.org/results/36277e43124ddec073e5d7697c86cd98ea9f063e |     
    i686     |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/5955b8bd2923c52c6ba1bbfddcc981c1b3ef3441 | ORPH
  riscv64    |        openblas-0.3.34         | NOK | https://autobuild.buildroot.org/results/433570b83294dbc05a87a2cbaeeb71598038bf02 |     
    mips     |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/1f0fc4e99c61f2e491f91d5fbf352953f0bbbe89 |     
   x86_64    |  openvmtools-13.1.0-25218885   | NOK | https://autobuild.buildroot.org/results/5354ddb41ad62add1ac1b99f672509b731c8325e |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/2ea4dcb2989584002bdb5a98e2d92b9601f6bbb0 |     
   x86_64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/f60adae5dcc9683a56baf7d4e88ab99c1d509394 |     
  mips64el   |        procps-ng-4.0.6         | NOK | https://autobuild.buildroot.org/results/82fa2ee1a1dd80aade62757ed6a87c6c7ff9c3aa | ORPH
    i686     |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/c5b623ed649ee27de3bf18a330796f8719f6c1bc |     
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/b3f618e671c279a10557f028169f1f497cfbeaa2 |     
powerpc64le  | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/a8d36d99f228da535b071b842c6c00046681713d |     
  mips64el   | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/e60df6490c42cfca3c0f8f2e653da86ef53db635 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/c3b1ccfc9d78de90e99b5403be53521a67947d94 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/d0a796f7d8edf6a62099be3662f9cbf86c34d2ea |     
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/e13a4ace9c103aa751af8a277e4cf48a99d14027 |     
    m68k     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/3b847ceeb4386437d3b19652942e82cd8c55b235 |     
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/7ca6fe77e01311bda37e58bfddd723f27f4b4943 |     
powerpc64le  | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/a71d97ac05dd66ff24fd49d74b013af9050ae092 |     
  mips64el   |     s6-linux-init-1.1.2.1      | NOK | https://autobuild.buildroot.org/results/dc6f338d312bd83dd19b94e911563cfb6fc604b1 |     
   x86_64    |     s6-networking-2.7.0.4      | NOK | https://autobuild.buildroot.org/results/429c95361ba021e7c18d99905f3ad43b921a120b |     
  mips64el   |     s6-networking-2.7.0.4      | NOK | https://autobuild.buildroot.org/results/3b10429444ceec70754a7fdf934795c66c53d040 |     
   x86_64    |   s6-portable-utils-2.3.0.4    | NOK | https://autobuild.buildroot.org/results/e6dd5146c0d2a9644007c1f63c1e6b8ad211de7c |     
  mips64el   |        skalibs-2.14.3.0        | NOK | https://autobuild.buildroot.org/results/45811490e95ed49574828b913b6e9613c1ec9858 |     
powerpc64le  |        trousers-0.3.15         | NOK | https://autobuild.buildroot.org/results/d381f757f2dce6097b33452008a6f1809ee0a1db |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/49caeec8f98c858c58714e2d513fa0f7e562f33a |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/428e8ad4c048a4a8d8feecb12133f00f3f4d21ec |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/437de9efd6042f891665b79b9407d2c7c7ac7480 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/e71a77ea4560f2fcf9f373058a19c2839c4e3cff |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/46f5e85e2c9ae63cf678e9b54225975c4596e1b1 |     
   x86_64    |       util-linux-2.41.6        | NOK | https://autobuild.buildroot.org/results/159b64616a598c0840ecc13bcb9e1a93942fa691 |     
  aarch64    |       util-linux-2.41.6        | NOK | https://autobuild.buildroot.org/results/079d251cada3c23047d9d0c64541edc72360a4cf |     
  mips64el   |       vorbis-tools-1.4.3       | NOK | https://autobuild.buildroot.org/results/2fb230a901ac4990dacdd9c7905e15eda0dcb458 | ORPH
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/20653eb0a8583f07bb8400c6a910226a4c7cc852 |     
  aarch64    |          xvisor-0.3.2          | NOK | https://autobuild.buildroot.org/results/2a77bc3c7d628c697e16d6ce8a323b2c21076226 |     
    arm      |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/7640b9d170cdf7682c6274062f2f841033d400b6 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                 glibmm-2.76.0 | 1 
                host-gcc-final | 1 
             libxmlsec1-1.3.13 | 1 
               madplay-0.15.2b | 1 
                   perl-5.42.3 | 1 
            python-iwlib-1.7.0 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/e3d34caffa2cc6ea86d63915b4e9c63ed9481a6a |     
  mips64el   |         host-gcc-final         | TIM | https://autobuild.buildroot.org/results/6fff26c9f7390c9883701a31d0b40cdabeb8668d |     
    i686     |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/963f91590e231e70400e6f760bb5d7220f8f47f2 |     
  mips64el   |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/e89ab3373ae0cb93453d927b3c0cdab355db66d6 | ORPH
    arm      |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/fea30a56f32573b9a0cf6b63ab57a69f72362b0e |     
  aarch64    |       python-iwlib-1.7.0       | NOK | https://autobuild.buildroot.org/results/6df42f076324cc50ae771cd820c7ea3c4c1798bc |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                   perl-5.42.3 | 2 
                    ccid-1.5.2 | 1 
            python-iwlib-1.7.0 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |           ccid-1.5.2           | NOK | https://autobuild.buildroot.org/results/48a509cbef3ad16a58aada2f87413bd02a02cf25 | ORPH
   x86_64    |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/798817b9ff832d090f63587376cfeb1a227c3f1f |     
   x86_64    |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/2ce81d112d061049d5a638da64555b0cd7558968 |     
powerpc64le  |       python-iwlib-1.7.0       | NOK | https://autobuild.buildroot.org/results/5df5c8e3a8de58fed68c811887600007b6221a3e |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

                   bird-2.15.1 | 2 
                  clamav-1.4.3 | 2 
              dropbear-2026.95 | 2 
package/linux-headers/linux... | 2 
                    ccid-1.5.2 | 1 
                   crun-1.18.2 | 1 
                  gensio-2.5.5 | 1 
        host-python-lxml-5.3.0 | 1 
              libmodbus-3.1.11 | 1 
               libnpupnp-4.2.2 | 1 
     libphidget-2.1.9.20190409 | 1 
   openvmtools-11.3.5-18557794 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |          bird-2.15.1           | NOK | https://autobuild.buildroot.org/results/0ba8490acac6ee60cbb0fc8bd762a4612eb3225a |     
   x86_64    |          bird-2.15.1           | NOK | https://autobuild.buildroot.org/results/cf3afa756eff9a7cdfda0e56f414ee72c9c026d2 |     
  aarch64    |           ccid-1.5.2           | NOK | https://autobuild.buildroot.org/results/1db0a876cd3b76fd1db454309fffc866b63d3d4b | ORPH
   x86_64    |          clamav-1.4.3          | NOK | https://autobuild.buildroot.org/results/9afad6bc74a107e7494bc0f5bf696279083a84db |     
powerpc64le  |          clamav-1.4.3          | NOK | https://autobuild.buildroot.org/results/b8676158ef24aa5e0f9e8f337af81875444fcd8b |     
powerpc64le  |          crun-1.18.2           | NOK | https://autobuild.buildroot.org/results/916e8491e7f63fd37e9d64cf5c9a6cd3a70356cc |     
powerpc64le  |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/b07a3786df27f602e332a7e5db01999f75d218fa |     
    arm      |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/e12f295538df6485be050f14048c42f257826e0c |     
   arceb     |          gensio-2.5.5          | NOK | https://autobuild.buildroot.org/results/caf4343b323780fff22174f62c96a506aa54c250 |     
    i686     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/47ffd1c9416c450796e40d34127050488988ad9b |     
  mips64el   |        libmodbus-3.1.11        | NOK | https://autobuild.buildroot.org/results/6045a8274fa97a891724db446d92f041e515ae09 |     
   x86_64    |        libnpupnp-4.2.2         | NOK | https://autobuild.buildroot.org/results/5b30973ed3c8378aacc9e3c2e831098a98072e04 |     
  aarch64    |   libphidget-2.1.9.20190409    | NOK | https://autobuild.buildroot.org/results/ce7e4580b31f376cd5b13ab4283d36dc0c4920ca |     
   x86_64    |  openvmtools-11.3.5-18557794   | NOK | https://autobuild.buildroot.org/results/8faba3a5af41c838be3b2d11384d09233cf434df |     
   arceb     | package/linux-headers/linux... | NOK | https://autobuild.buildroot.org/results/a23a16a80435db5e1961aa9b7e310fd8e9778185 |     
powerpc64le  | package/linux-headers/linux... | NOK | https://autobuild.buildroot.org/results/788f2afae0fb9650186588b92cc955750c6b61f4 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
